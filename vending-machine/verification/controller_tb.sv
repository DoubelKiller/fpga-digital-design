// New portfolio regression for the Verilog emitted by the 2024 group design.
// The controller's sum input is an external port. Stock is reached by real sales.
`timescale 1ns/1ps
module controller_tb;
  integer sales=0, alarms=0, coin_cases=0;
  reg clk=0, rst=0, two=0, five=0, buy=0, refill=0;
  reg [4:0] price;
  reg [6:0] credit;
  wire [6:0] next_credit;
  wire [13:0] leds;
  wire vend, alarm;
  FSM controller(.clock(clk), .reset(rst), .io_price(price), .io_sum(credit),
    .io_coin2(two), .io_coin5(five), .io_buy(buy), .io_refill(refill),
    .io_newSum(next_credit), .io_lights(leds), .io_releaseCan(vend), .io_alarm(alarm));

  task tick;
    begin #5 clk=1; #5 clk=0; end
  endtask
  function automatic [13:0] mask(input integer stock);
    mask = ((1 << stock)-1) << (14-stock);
  endfunction
  task automatic check_buy(input integer balance, cost, stock, input integer count_case);
    reg ok;
    integer expected;
    begin
      credit=balance; price=cost; buy=1; #1;
      ok=(stock>0 && balance>0 && balance>=cost);
      expected=ok ? balance-cost : balance;
      if (leds!==mask(stock) || next_credit!==expected || vend!==0 || alarm!==0)
        $fatal(1,"Pre-edge mismatch credit=%0d price=%0d stock=%0d",balance,cost,stock);
      tick;
      if (vend!==ok || alarm!==!ok || leds!==mask(stock-ok))
        $fatal(1,"Decision mismatch credit=%0d price=%0d stock=%0d",balance,cost,stock);
      if (count_case) begin
        if (vend) sales=sales+1;
        else alarms=alarms+1;
      end
      buy=0; tick;
      if (vend!==0 || alarm!==0) $fatal(1,"Button release did not clear outputs");
    end
  endtask
  integer s,p,q,c,total;
  initial begin
    credit=0; price=0; rst=1; tick; rst=0; tick;
    for (s=0;s<100;s=s+1) begin
      for (p=0;p<32;p=p+1) begin
        refill=1; tick; refill=0; tick;
        for (q=14;q>=0;q=q-1) begin
          check_buy(s,p,q,1);
          // A denied purchase does not consume stock. Make a separate setup sale.
          if (q>0 && (s==0 || s<p)) check_buy(1,1,q,0);
        end
      end
    end
    if (sales!==37842 || alarms!==10158) $fatal(1,"Coverage count mismatch");
    $display("PASS decisions=%0d released=%0d alarm=%0d",sales+alarms,sales,alarms);
    refill=1; tick; refill=0; tick;
    for (s=0;s<100;s=s+1) begin
      for (c=2;c<=5;c=c+3) begin
        credit=s; two=(c==2); five=(c==5); tick;
        total=(s+c>99) ? 99 : s+c;
        if (next_credit!==total || leds!==mask(14) || vend!==0 || alarm!==0)
          $fatal(1,"Coin mismatch %0d + %0d",s,c);
        two=0; five=0; tick;
        coin_cases=coin_cases+1;
      end
    end
    $display("PASS coin updates=%0d",coin_cases);
    $finish;
  end
endmodule
