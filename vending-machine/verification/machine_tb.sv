// New end-to-end sequence. Only the buttons, price and reset drive the machine.
// The hierarchical sum probe observes the credit register without modifying it.
`timescale 1ns/1ps
module machine_tb;
  reg clk=0, rst=0, two=0, five=0, buy=0, refill=0;
  reg [4:0] price=4;
  wire [13:0] leds;
  wire vend, alarm;
  wire [6:0] seg;
  wire [3:0] an;
  VendingMachine dut(.clock(clk), .reset(rst), .io_price(price), .io_buy(buy),
    .io_coin2(two), .io_coin5(five), .io_refill(refill), .io_lights(leds),
    .io_releaseCan(vend), .io_alarm(alarm), .io_an(an), .io_seg(seg));
  task tick;
    begin #5 clk=1; #5 clk=0; end
  endtask
  task automatic verify(input integer balance, stock, input bit release_led, alarm_led);
    reg [13:0] expected;
    begin
      expected=((1<<stock)-1) << (14-stock);
      if (dut.sum!==balance || leds!==expected || vend!==release_led || alarm!==alarm_led)
        $fatal(1,"Mismatch at %0t credit=%0d stock=%b vend=%b alarm=%b",
               $time,dut.sum,leds,vend,alarm);
    end
  endtask
  task automatic log_row(input [8*16-1:0] label);
    $display("TRACE %0s %0d %0d %014b %b %b",label,dut.sum,price,leds,vend,alarm);
  endtask
  integer i;
  initial begin
    rst=1; tick; rst=0; tick; verify(0,14,0,0);
    // One long press and eleven more 5 kr presses, then 2 kr, gives 62 kr.
    five=1; repeat(7) tick; verify(5,14,0,0); five=0; tick;
    repeat(11) begin five=1; tick; five=0; tick; end
    two=1; tick; two=0; tick; verify(62,14,0,0);
    for (i=1;i<=13;i=i+1) begin
      buy=1; tick; verify(62-4*i,14-i,1,0); buy=0; tick;
    end
    verify(10,1,0,0); log_row("ready");
    buy=1; tick; verify(6,0,1,0); log_row("last");
    repeat(5) begin tick; verify(6,0,1,0); end
    log_row("held");
    buy=0; tick; verify(6,0,0,0);
    buy=1; tick; verify(6,0,0,1); log_row("empty");
    repeat(3) begin tick; verify(6,0,0,1); end
    buy=0; tick; verify(6,0,0,0);
    refill=1; tick; verify(6,0,0,0);
    refill=0; tick; verify(6,14,0,0); log_row("refilled");
    buy=1; tick; verify(2,13,1,0); log_row("resumed");
    buy=0; tick; buy=1; tick; verify(2,13,0,1); log_row("short");
    buy=0; tick;
    // At zero price, a positive balance permits a sale and zero credit does not.
    price=0; buy=1; tick; verify(2,12,1,0);
    buy=0; rst=1; tick; rst=0; tick; verify(0,14,0,0);
    if (an!==4'b0111 || seg!==7'b1000110) $fatal(1,"Expected first C at idle");
    buy=1; tick; verify(0,14,0,1);
    $display("PASS machine sequence");
    $finish;
  end
endmodule
