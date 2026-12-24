// New black-box checks for the synthesized teaching designs.
// Uses Icarus Verilog with modules exported by GHDL --synth --out=verilog.
// The FSM clock is driven directly, independently of the board divider.
`timescale 1ns/1ps
module netlist_tb;
  reg [3:0] x, y;
  wire [4:0] sum;
  wire prime_report, prime_now;
  wire co, s;
  reg clk, rst, brake, hazard, l, r;
  wire [2:0] left_led, right_led, single_led;

  adder add4(x,y,sum);
  full_adder fa(x[2],x[1],x[0],co,s);
  prime from_report(x,prime_report);
  prime_corrected revised(x,prime_now);
  Blink_FSM single_side(l,hazard,clk,rst,single_led[2],single_led[1],single_led[0]);
  Thunderbird pair(.B(brake),.H(hazard),.L(l),.R(r),.Clock(clk),.Reset(rst),
                   .L0(left_led[0]),.L1(left_led[1]),.L2(left_led[2]),
                   .R0(right_led[0]),.R1(right_led[1]),.R2(right_led[2]));

  task tick;
    begin #4; clk=1; #5; clk=0; #1; end
  endtask
  task clear_lamps;
    begin
      rst=1; {l,r,brake,hazard}=0; tick; rst=0;
      if ({left_led,right_led,single_led} !== 9'b0) $fatal(1,"Reset mismatch");
    end
  endtask

  function automatic [2:0] lamps(input integer phase);
    lamps=(1 << phase)-1;
  endfunction
  function automatic integer advance(input integer a, other, turn, b, h);
    if (h) advance=(a==3 && other==3)?0:3;
    else if (b && !turn) advance=3;
    else if (a==3) advance=0;
    else if (a==1 || a==2) advance=a+1;
    else advance=(turn && (b || other==0 || other==3))?1:0;
  endfunction
  task check_pair(input integer lp,rp);
    if (left_led !== lamps(lp) || right_led !== lamps(rp))
      $fatal(1,"Expected phases %0d %0d, got lamps %b %b",lp,rp,left_led,right_led);
  endtask
  integer i,j,p,q,k,rows,expected;
  reg [15:0] primes;
  initial begin
    clk=0; primes=16'h28ac; // High at 2, 3, 5, 7, 11, 13.
    for (i=0;i<16;i=i+1) begin
      x=i; #1;
      if (prime_now !== primes[i] || prime_report !== (primes[i] || i==1))
        $fatal(1,"Prime detector mismatch at %0d",i);
      if (i<8) begin
        expected=x[2]+x[1]+x[0];
        if ({co,s} !== expected[1:0]) $fatal(1,"Full adder mismatch");
      end
      for (j=0;j<16;j=j+1) begin
        y=j; #1;
        if (sum !== i+j) $fatal(1,"Adder mismatch at %0d + %0d",i,j);
      end
    end
    $display("PASS prime at 16 inputs (report high at 1), full adder at 8, ripple adder at 256");
    for (p=0;p<4;p=p+1)
      for (i=0;i<4;i=i+1) begin
        clear_lamps; l=1; repeat(p) tick;
        {hazard,l}=i; tick;
        expected=(p==3)?0:hazard?3:(p==0)?l:p+1;
        if (single_led !== lamps(expected)) $fatal(1,"Single-side FSM mismatch");
      end
    rows=0;
    for (p=0;p<4;p=p+1) for (q=0;q<4;q=q+1) begin
      // An in-progress sweep on one side permits only dark or solid on the other.
      if (p==0 || p==3 || q==0 || q==3) begin
        for (i=0;i<12;i=i+1) begin
          clear_lamps;
          if (p==3 && q==3) begin brake=1; tick; end
          else if (p==0 || (p==3 && q>0)) begin brake=(p==3); r=1; repeat(q) tick; end
          else begin brake=(q==3); l=1; repeat(p) tick; end
          check_pair(p,q);
          l=(i%3==1); r=(i%3==2); hazard=(i>=6); brake=(i%6>=3);
          tick;
          check_pair(advance(p,q,l,brake,hazard),advance(q,p,r,brake,hazard));
          rows=rows+1;
        end
      end
    end
    if (rows!=144) $fatal(1,"Incomplete coverage");
    $display("PASS 16 single-side and 144 paired state/input combinations");
    clear_lamps;
    for (k=1;k<=12;k=k+1) begin
      l=(k<=8); brake=(k>=5 && k<=8); hazard=(k>8); tick;
      $display("TRACE %0d %b %b",k,left_led,right_led);
    end
    $finish;
  end
endmodule
