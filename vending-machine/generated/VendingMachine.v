module FSM(
  input         clock,
  input         reset,
  input  [4:0]  io_price, // @[archive/design/FSM.scala 6:14]
  input         io_coin2, // @[archive/design/FSM.scala 6:14]
  input         io_coin5, // @[archive/design/FSM.scala 6:14]
  input         io_buy, // @[archive/design/FSM.scala 6:14]
  output        io_releaseCan, // @[archive/design/FSM.scala 6:14]
  output        io_alarm, // @[archive/design/FSM.scala 6:14]
  input         io_refill, // @[archive/design/FSM.scala 6:14]
  input  [6:0]  io_sum, // @[archive/design/FSM.scala 6:14]
  output [6:0]  io_newSum, // @[archive/design/FSM.scala 6:14]
  output [13:0] io_lights, // @[archive/design/FSM.scala 6:14]
  output        io_isEnough // @[archive/design/FSM.scala 6:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
`endif // RANDOMIZE_REG_INIT
  reg [13:0] canLights; // @[archive/design/FSM.scala 24:26]
  wire [6:0] _GEN_37 = {{2'd0}, io_price}; // @[archive/design/FSM.scala 27:25]
  reg [2:0] stateReg; // @[archive/design/FSM.scala 39:25]
  reg  REG; // @[archive/design/FSM.scala 30:21]
  wire  _T_4 = io_buy & ~REG; // @[archive/design/FSM.scala 30:11]
  wire [6:0] _io_newSum_T_1 = io_sum - _GEN_37; // @[archive/design/FSM.scala 49:31]
  wire [14:0] _canLights_T = {canLights, 1'h0}; // @[archive/design/FSM.scala 50:34]
  wire  _GEN_0 = ~io_isEnough | io_sum == 7'h0 ? 1'h0 : 1'h1; // @[archive/design/FSM.scala 45:46 46:20 48:20]
  wire [6:0] _GEN_1 = ~io_isEnough | io_sum == 7'h0 ? io_sum : _io_newSum_T_1; // @[archive/design/FSM.scala 22:13 45:46 49:21]
  wire [14:0] _GEN_2 = ~io_isEnough | io_sum == 7'h0 ? {{1'd0}, canLights} : _canLights_T; // @[archive/design/FSM.scala 24:26 45:46 50:21]
  reg  REG_1; // @[archive/design/FSM.scala 30:21]
  wire  _T_9 = io_coin5 & ~REG_1; // @[archive/design/FSM.scala 30:11]
  reg  REG_2; // @[archive/design/FSM.scala 30:21]
  wire  _T_11 = io_coin2 & ~REG_2; // @[archive/design/FSM.scala 30:11]
  reg  REG_3; // @[archive/design/FSM.scala 30:21]
  wire  _T_13 = io_refill & ~REG_3; // @[archive/design/FSM.scala 30:11]
  wire [2:0] _GEN_3 = _T_13 ? 3'h5 : stateReg; // @[archive/design/FSM.scala 56:42 57:18 39:25]
  wire [2:0] _GEN_4 = _T_11 ? 3'h3 : _GEN_3; // @[archive/design/FSM.scala 54:41 55:18]
  wire [6:0] _GEN_7 = _T_4 ? _GEN_1 : io_sum; // @[archive/design/FSM.scala 22:13 44:33]
  wire [14:0] _GEN_8 = _T_4 ? _GEN_2 : {{1'd0}, canLights}; // @[archive/design/FSM.scala 24:26 44:33]
  wire  _GEN_9 = io_lights == 14'h0 ? 1'h0 : io_sum >= _GEN_37; // @[archive/design/FSM.scala 27:15 60:47 61:21]
  wire [2:0] _GEN_10 = ~io_buy ? 3'h4 : stateReg; // @[archive/design/FSM.scala 67:21 68:18 39:25]
  wire [6:0] _io_newSum_T_3 = io_sum + 7'h5; // @[archive/design/FSM.scala 83:29]
  wire [6:0] _GEN_12 = io_sum >= 7'h5e ? 7'h63 : _io_newSum_T_3; // @[archive/design/FSM.scala 80:28 81:19 83:19]
  wire [6:0] _io_newSum_T_5 = io_sum + 7'h2; // @[archive/design/FSM.scala 92:29]
  wire [6:0] _GEN_13 = io_sum >= 7'h61 ? 7'h63 : _io_newSum_T_5; // @[archive/design/FSM.scala 89:28 90:19 92:19]
  wire [13:0] _GEN_14 = 3'h5 == stateReg ? 14'h3fff : canLights; // @[archive/design/FSM.scala 42:20 98:17 24:26]
  wire [2:0] _GEN_15 = 3'h5 == stateReg ? 3'h4 : stateReg; // @[archive/design/FSM.scala 42:20 99:16 39:25]
  wire [6:0] _GEN_16 = 3'h3 == stateReg ? _GEN_13 : io_sum; // @[archive/design/FSM.scala 22:13 42:20]
  wire [2:0] _GEN_17 = 3'h3 == stateReg ? 3'h4 : _GEN_15; // @[archive/design/FSM.scala 42:20 94:16]
  wire [13:0] _GEN_18 = 3'h3 == stateReg ? canLights : _GEN_14; // @[archive/design/FSM.scala 42:20 24:26]
  wire [6:0] _GEN_19 = 3'h2 == stateReg ? _GEN_12 : _GEN_16; // @[archive/design/FSM.scala 42:20]
  wire [2:0] _GEN_20 = 3'h2 == stateReg ? 3'h4 : _GEN_17; // @[archive/design/FSM.scala 42:20 85:16]
  wire [13:0] _GEN_21 = 3'h2 == stateReg ? canLights : _GEN_18; // @[archive/design/FSM.scala 42:20 24:26]
  wire [6:0] _GEN_24 = 3'h1 == stateReg ? io_sum : _GEN_19; // @[archive/design/FSM.scala 22:13 42:20]
  wire [13:0] _GEN_25 = 3'h1 == stateReg ? canLights : _GEN_21; // @[archive/design/FSM.scala 42:20 24:26]
  wire  _GEN_28 = 3'h0 == stateReg ? 1'h0 : 3'h1 == stateReg; // @[archive/design/FSM.scala 21:17 42:20]
  wire [6:0] _GEN_29 = 3'h0 == stateReg ? io_sum : _GEN_24; // @[archive/design/FSM.scala 22:13 42:20]
  wire [13:0] _GEN_30 = 3'h0 == stateReg ? canLights : _GEN_25; // @[archive/design/FSM.scala 42:20 24:26]
  wire [14:0] _GEN_33 = 3'h4 == stateReg ? _GEN_8 : {{1'd0}, _GEN_30}; // @[archive/design/FSM.scala 42:20]
  wire [14:0] _GEN_39 = reset ? 15'h3fff : _GEN_33; // @[archive/design/FSM.scala 24:{26,26}]
  assign io_releaseCan = 3'h4 == stateReg ? 1'h0 : _GEN_28; // @[archive/design/FSM.scala 21:17 42:20]
  assign io_alarm = 3'h4 == stateReg ? 1'h0 : 3'h0 == stateReg; // @[archive/design/FSM.scala 20:12 42:20]
  assign io_newSum = 3'h4 == stateReg ? _GEN_7 : _GEN_29; // @[archive/design/FSM.scala 42:20]
  assign io_lights = canLights; // @[archive/design/FSM.scala 25:13]
  assign io_isEnough = 3'h4 == stateReg ? _GEN_9 : io_sum >= _GEN_37; // @[archive/design/FSM.scala 27:15 42:20]
  always @(posedge clock) begin
    canLights <= _GEN_39[13:0]; // @[archive/design/FSM.scala 24:{26,26}]
    if (reset) begin // @[archive/design/FSM.scala 39:25]
      stateReg <= 3'h4; // @[archive/design/FSM.scala 39:25]
    end else if (3'h4 == stateReg) begin // @[archive/design/FSM.scala 42:20]
      if (_T_4) begin // @[archive/design/FSM.scala 44:33]
        stateReg <= {{2'd0}, _GEN_0};
      end else if (_T_9) begin // @[archive/design/FSM.scala 52:41]
        stateReg <= 3'h2; // @[archive/design/FSM.scala 53:18]
      end else begin
        stateReg <= _GEN_4;
      end
    end else if (3'h0 == stateReg) begin // @[archive/design/FSM.scala 42:20]
      stateReg <= _GEN_10;
    end else if (3'h1 == stateReg) begin // @[archive/design/FSM.scala 42:20]
      stateReg <= _GEN_10;
    end else begin
      stateReg <= _GEN_20;
    end
    REG <= io_buy; // @[archive/design/FSM.scala 30:21]
    REG_1 <= io_coin5; // @[archive/design/FSM.scala 30:21]
    REG_2 <= io_coin2; // @[archive/design/FSM.scala 30:21]
    REG_3 <= io_refill; // @[archive/design/FSM.scala 30:21]
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  canLights = _RAND_0[13:0];
  _RAND_1 = {1{`RANDOM}};
  stateReg = _RAND_1[2:0];
  _RAND_2 = {1{`RANDOM}};
  REG = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  REG_1 = _RAND_3[0:0];
  _RAND_4 = {1{`RANDOM}};
  REG_2 = _RAND_4[0:0];
  _RAND_5 = {1{`RANDOM}};
  REG_3 = _RAND_5[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module SevenSegTxt(
  input  [3:0] io_in, // @[archive/design/SevenSegTxt.scala 6:14]
  output [6:0] io_out // @[archive/design/SevenSegTxt.scala 6:14]
);
  wire [6:0] _GEN_4 = 4'h8 == io_in ? 7'h77 : 7'h0; // @[archive/design/SevenSegTxt.scala 13:17 22:23]
  wire [6:0] _GEN_5 = 4'h7 == io_in ? 7'h38 : _GEN_4; // @[archive/design/SevenSegTxt.scala 13:17 21:23]
  wire [6:0] _GEN_6 = 4'h6 == io_in ? 7'h3f : _GEN_5; // @[archive/design/SevenSegTxt.scala 13:17 20:23]
  wire [6:0] _GEN_7 = 4'h5 == io_in ? 7'h39 : _GEN_6; // @[archive/design/SevenSegTxt.scala 13:17 19:23]
  wire [6:0] _GEN_8 = 4'h4 == io_in ? 7'h40 : _GEN_7; // @[archive/design/SevenSegTxt.scala 13:17 18:23]
  wire [6:0] _GEN_9 = 4'h3 == io_in ? 7'h77 : _GEN_8; // @[archive/design/SevenSegTxt.scala 13:17 17:23]
  wire [6:0] _GEN_10 = 4'h2 == io_in ? 7'h39 : _GEN_9; // @[archive/design/SevenSegTxt.scala 13:17 16:23]
  wire [6:0] _GEN_11 = 4'h1 == io_in ? 7'h3f : _GEN_10; // @[archive/design/SevenSegTxt.scala 13:17 15:23]
  assign io_out = 4'h0 == io_in ? 7'h39 : _GEN_11; // @[archive/design/SevenSegTxt.scala 13:17 14:23]
endmodule
module dispTxt(
  input        clock,
  input        reset,
  input        io_active, // @[archive/design/dispTxt.scala 6:14]
  output [6:0] io_seg, // @[archive/design/dispTxt.scala 6:14]
  output [3:0] io_an // @[archive/design/dispTxt.scala 6:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
`endif // RANDOMIZE_REG_INIT
  wire [3:0] sevSegTxt_io_in; // @[archive/design/dispTxt.scala 14:25]
  wire [6:0] sevSegTxt_io_out; // @[archive/design/dispTxt.scala 14:25]
  reg [1:0] countReg; // @[archive/design/dispTxt.scala 17:25]
  reg [16:0] countMax; // @[archive/design/dispTxt.scala 18:25]
  wire [16:0] _countMax_T_1 = countMax + 17'h1; // @[archive/design/dispTxt.scala 19:24]
  wire [1:0] _countReg_T_1 = countReg + 2'h1; // @[archive/design/dispTxt.scala 21:26]
  reg [31:0] countRegTxt; // @[archive/design/dispTxt.scala 32:28]
  reg [3:0] countTxt; // @[archive/design/dispTxt.scala 33:25]
  wire [31:0] _countRegTxt_T_1 = countRegTxt + 32'h1; // @[archive/design/dispTxt.scala 35:32]
  wire [3:0] _countTxt_T_1 = countTxt + 4'h1; // @[archive/design/dispTxt.scala 46:28]
  wire [4:0] _sevSegTxt_io_in_T = {{1'd0}, countTxt}; // @[archive/design/dispTxt.scala 53:35]
  wire [3:0] _sevSegTxt_io_in_T_5 = countTxt + 4'h2; // @[archive/design/dispTxt.scala 61:35]
  wire [3:0] _sevSegTxt_io_in_T_7 = countTxt + 4'h3; // @[archive/design/dispTxt.scala 65:35]
  wire [3:0] _GEN_7 = 2'h3 == countReg ? _sevSegTxt_io_in_T_7 : 4'h0; // @[archive/design/dispTxt.scala 50:19 51:20 65:23]
  wire [3:0] _GEN_8 = 2'h3 == countReg ? 4'h1 : 4'he; // @[archive/design/dispTxt.scala 51:20 66:14 13:27]
  wire [3:0] _GEN_9 = 2'h2 == countReg ? _sevSegTxt_io_in_T_5 : _GEN_7; // @[archive/design/dispTxt.scala 51:20 61:23]
  wire [3:0] _GEN_10 = 2'h2 == countReg ? 4'h2 : _GEN_8; // @[archive/design/dispTxt.scala 51:20 62:14]
  wire [3:0] _GEN_11 = 2'h1 == countReg ? _countTxt_T_1 : _GEN_9; // @[archive/design/dispTxt.scala 51:20 57:23]
  wire [3:0] _GEN_12 = 2'h1 == countReg ? 4'h4 : _GEN_10; // @[archive/design/dispTxt.scala 51:20 58:14]
  wire [3:0] select = 2'h0 == countReg ? 4'h8 : _GEN_12; // @[archive/design/dispTxt.scala 51:20 54:14]
  wire [6:0] sevSeg = sevSegTxt_io_out; // @[archive/design/dispTxt.scala 12:27 70:10]
  SevenSegTxt sevSegTxt ( // @[archive/design/dispTxt.scala 14:25]
    .io_in(sevSegTxt_io_in),
    .io_out(sevSegTxt_io_out)
  );
  assign io_seg = ~sevSeg; // @[archive/design/dispTxt.scala 72:13]
  assign io_an = ~select; // @[archive/design/dispTxt.scala 71:12]
  assign sevSegTxt_io_in = 2'h0 == countReg ? _sevSegTxt_io_in_T[3:0] : _GEN_11; // @[archive/design/dispTxt.scala 51:20 53:23]
  always @(posedge clock) begin
    if (reset) begin // @[archive/design/dispTxt.scala 17:25]
      countReg <= 2'h0; // @[archive/design/dispTxt.scala 17:25]
    end else if (countMax == 17'h186a0) begin // @[archive/design/dispTxt.scala 20:33]
      countReg <= _countReg_T_1; // @[archive/design/dispTxt.scala 21:14]
    end
    if (reset) begin // @[archive/design/dispTxt.scala 18:25]
      countMax <= 17'h0; // @[archive/design/dispTxt.scala 18:25]
    end else if (countMax == 17'h186a0) begin // @[archive/design/dispTxt.scala 20:33]
      countMax <= 17'h0; // @[archive/design/dispTxt.scala 22:14]
    end else begin
      countMax <= _countMax_T_1; // @[archive/design/dispTxt.scala 19:12]
    end
    if (reset) begin // @[archive/design/dispTxt.scala 32:28]
      countRegTxt <= 32'h0; // @[archive/design/dispTxt.scala 32:28]
    end else if (countRegTxt == 32'h5f5e100) begin // @[archive/design/dispTxt.scala 41:45]
      countRegTxt <= 32'h0; // @[archive/design/dispTxt.scala 42:17]
    end else if (io_active) begin // @[archive/design/dispTxt.scala 34:19]
      countRegTxt <= _countRegTxt_T_1; // @[archive/design/dispTxt.scala 35:17]
    end else begin
      countRegTxt <= 32'h0; // @[archive/design/dispTxt.scala 37:17]
    end
    if (reset) begin // @[archive/design/dispTxt.scala 33:25]
      countTxt <= 4'h0; // @[archive/design/dispTxt.scala 33:25]
    end else if (countRegTxt == 32'h5f5e100) begin // @[archive/design/dispTxt.scala 41:45]
      if (countTxt == 4'h9) begin // @[archive/design/dispTxt.scala 43:28]
        countTxt <= 4'h0; // @[archive/design/dispTxt.scala 44:16]
      end else begin
        countTxt <= _countTxt_T_1; // @[archive/design/dispTxt.scala 46:16]
      end
    end else if (!(io_active)) begin // @[archive/design/dispTxt.scala 34:19]
      countTxt <= 4'h0; // @[archive/design/dispTxt.scala 38:14]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  countReg = _RAND_0[1:0];
  _RAND_1 = {1{`RANDOM}};
  countMax = _RAND_1[16:0];
  _RAND_2 = {1{`RANDOM}};
  countRegTxt = _RAND_2[31:0];
  _RAND_3 = {1{`RANDOM}};
  countTxt = _RAND_3[3:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module SevenSegDec(
  input  [3:0] io_in, // @[archive/design/SevenSegDec.scala 6:14]
  output [6:0] io_out // @[archive/design/SevenSegDec.scala 6:14]
);
  wire [6:0] _GEN_0 = 4'hf == io_in ? 7'h71 : 7'h0; // @[archive/design/SevenSegDec.scala 15:17 11:27 31:28]
  wire [6:0] _GEN_1 = 4'he == io_in ? 7'h79 : _GEN_0; // @[archive/design/SevenSegDec.scala 15:17 30:28]
  wire [6:0] _GEN_2 = 4'hd == io_in ? 7'h5e : _GEN_1; // @[archive/design/SevenSegDec.scala 15:17 29:28]
  wire [6:0] _GEN_3 = 4'hc == io_in ? 7'h39 : _GEN_2; // @[archive/design/SevenSegDec.scala 15:17 28:28]
  wire [6:0] _GEN_4 = 4'hb == io_in ? 7'h7c : _GEN_3; // @[archive/design/SevenSegDec.scala 15:17 27:28]
  wire [6:0] _GEN_5 = 4'ha == io_in ? 7'h77 : _GEN_4; // @[archive/design/SevenSegDec.scala 15:17 26:28]
  wire [6:0] _GEN_6 = 4'h9 == io_in ? 7'h6f : _GEN_5; // @[archive/design/SevenSegDec.scala 15:17 25:28]
  wire [6:0] _GEN_7 = 4'h8 == io_in ? 7'h7f : _GEN_6; // @[archive/design/SevenSegDec.scala 15:17 24:28]
  wire [6:0] _GEN_8 = 4'h7 == io_in ? 7'h7 : _GEN_7; // @[archive/design/SevenSegDec.scala 15:17 23:28]
  wire [6:0] _GEN_9 = 4'h6 == io_in ? 7'h7d : _GEN_8; // @[archive/design/SevenSegDec.scala 15:17 22:28]
  wire [6:0] _GEN_10 = 4'h5 == io_in ? 7'h6d : _GEN_9; // @[archive/design/SevenSegDec.scala 15:17 21:28]
  wire [6:0] _GEN_11 = 4'h4 == io_in ? 7'h66 : _GEN_10; // @[archive/design/SevenSegDec.scala 15:17 20:28]
  wire [6:0] _GEN_12 = 4'h3 == io_in ? 7'h4f : _GEN_11; // @[archive/design/SevenSegDec.scala 15:17 19:28]
  wire [6:0] _GEN_13 = 4'h2 == io_in ? 7'h5b : _GEN_12; // @[archive/design/SevenSegDec.scala 15:17 18:28]
  wire [6:0] _GEN_14 = 4'h1 == io_in ? 7'h6 : _GEN_13; // @[archive/design/SevenSegDec.scala 15:17 17:28]
  assign io_out = 4'h0 == io_in ? 7'h3f : _GEN_14; // @[archive/design/SevenSegDec.scala 15:17 16:28]
endmodule
module BCD(
  input        clock,
  input        reset,
  input  [7:0] io_sum, // @[archive/design/BCD.scala 6:14]
  input  [7:0] io_price, // @[archive/design/BCD.scala 6:14]
  output [6:0] io_seg, // @[archive/design/BCD.scala 6:14]
  output [3:0] io_an // @[archive/design/BCD.scala 6:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
`endif // RANDOMIZE_REG_INIT
  wire [3:0] decoder_io_in; // @[archive/design/BCD.scala 14:23]
  wire [6:0] decoder_io_out; // @[archive/design/BCD.scala 14:23]
  reg [1:0] countReg; // @[archive/design/BCD.scala 18:25]
  reg [16:0] countMax; // @[archive/design/BCD.scala 19:25]
  wire [16:0] _countMax_T_1 = countMax + 17'h1; // @[archive/design/BCD.scala 21:24]
  wire [1:0] _countReg_T_1 = countReg + 2'h1; // @[archive/design/BCD.scala 23:26]
  wire  _T_1 = 2'h0 == countReg; // @[archive/design/BCD.scala 27:20]
  wire  _T_2 = 2'h1 == countReg; // @[archive/design/BCD.scala 27:20]
  wire  _T_3 = 2'h2 == countReg; // @[archive/design/BCD.scala 27:20]
  wire  _T_4 = 2'h3 == countReg; // @[archive/design/BCD.scala 27:20]
  wire [3:0] _GEN_2 = 2'h3 == countReg ? 4'h8 : 4'he; // @[archive/design/BCD.scala 27:20 31:22 13:27]
  wire [3:0] _GEN_3 = 2'h2 == countReg ? 4'h4 : _GEN_2; // @[archive/design/BCD.scala 27:20 30:22]
  wire [3:0] _GEN_4 = 2'h1 == countReg ? 4'h2 : _GEN_3; // @[archive/design/BCD.scala 27:20 29:22]
  wire [3:0] select = 2'h0 == countReg ? 4'h1 : _GEN_4; // @[archive/design/BCD.scala 27:20 28:22]
  reg [7:0] BCD; // @[archive/design/BCD.scala 40:20]
  wire [7:0] _BCD_T_1 = countReg > 2'h1 ? io_sum : io_price; // @[archive/design/BCD.scala 41:22]
  wire [7:0] _GEN_7 = 7'h1 == _BCD_T_1[6:0] ? 8'h1 : 8'h0; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_8 = 7'h2 == _BCD_T_1[6:0] ? 8'h2 : _GEN_7; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_9 = 7'h3 == _BCD_T_1[6:0] ? 8'h3 : _GEN_8; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_10 = 7'h4 == _BCD_T_1[6:0] ? 8'h4 : _GEN_9; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_11 = 7'h5 == _BCD_T_1[6:0] ? 8'h5 : _GEN_10; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_12 = 7'h6 == _BCD_T_1[6:0] ? 8'h6 : _GEN_11; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_13 = 7'h7 == _BCD_T_1[6:0] ? 8'h7 : _GEN_12; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_14 = 7'h8 == _BCD_T_1[6:0] ? 8'h8 : _GEN_13; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_15 = 7'h9 == _BCD_T_1[6:0] ? 8'h9 : _GEN_14; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_16 = 7'ha == _BCD_T_1[6:0] ? 8'h10 : _GEN_15; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_17 = 7'hb == _BCD_T_1[6:0] ? 8'h11 : _GEN_16; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_18 = 7'hc == _BCD_T_1[6:0] ? 8'h12 : _GEN_17; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_19 = 7'hd == _BCD_T_1[6:0] ? 8'h13 : _GEN_18; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_20 = 7'he == _BCD_T_1[6:0] ? 8'h14 : _GEN_19; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_21 = 7'hf == _BCD_T_1[6:0] ? 8'h15 : _GEN_20; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_22 = 7'h10 == _BCD_T_1[6:0] ? 8'h16 : _GEN_21; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_23 = 7'h11 == _BCD_T_1[6:0] ? 8'h17 : _GEN_22; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_24 = 7'h12 == _BCD_T_1[6:0] ? 8'h18 : _GEN_23; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_25 = 7'h13 == _BCD_T_1[6:0] ? 8'h19 : _GEN_24; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_26 = 7'h14 == _BCD_T_1[6:0] ? 8'h20 : _GEN_25; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_27 = 7'h15 == _BCD_T_1[6:0] ? 8'h21 : _GEN_26; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_28 = 7'h16 == _BCD_T_1[6:0] ? 8'h22 : _GEN_27; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_29 = 7'h17 == _BCD_T_1[6:0] ? 8'h23 : _GEN_28; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_30 = 7'h18 == _BCD_T_1[6:0] ? 8'h24 : _GEN_29; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_31 = 7'h19 == _BCD_T_1[6:0] ? 8'h25 : _GEN_30; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_32 = 7'h1a == _BCD_T_1[6:0] ? 8'h26 : _GEN_31; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_33 = 7'h1b == _BCD_T_1[6:0] ? 8'h27 : _GEN_32; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_34 = 7'h1c == _BCD_T_1[6:0] ? 8'h28 : _GEN_33; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_35 = 7'h1d == _BCD_T_1[6:0] ? 8'h29 : _GEN_34; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_36 = 7'h1e == _BCD_T_1[6:0] ? 8'h30 : _GEN_35; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_37 = 7'h1f == _BCD_T_1[6:0] ? 8'h31 : _GEN_36; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_38 = 7'h20 == _BCD_T_1[6:0] ? 8'h32 : _GEN_37; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_39 = 7'h21 == _BCD_T_1[6:0] ? 8'h33 : _GEN_38; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_40 = 7'h22 == _BCD_T_1[6:0] ? 8'h34 : _GEN_39; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_41 = 7'h23 == _BCD_T_1[6:0] ? 8'h35 : _GEN_40; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_42 = 7'h24 == _BCD_T_1[6:0] ? 8'h36 : _GEN_41; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_43 = 7'h25 == _BCD_T_1[6:0] ? 8'h37 : _GEN_42; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_44 = 7'h26 == _BCD_T_1[6:0] ? 8'h38 : _GEN_43; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_45 = 7'h27 == _BCD_T_1[6:0] ? 8'h39 : _GEN_44; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_46 = 7'h28 == _BCD_T_1[6:0] ? 8'h40 : _GEN_45; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_47 = 7'h29 == _BCD_T_1[6:0] ? 8'h41 : _GEN_46; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_48 = 7'h2a == _BCD_T_1[6:0] ? 8'h42 : _GEN_47; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_49 = 7'h2b == _BCD_T_1[6:0] ? 8'h43 : _GEN_48; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_50 = 7'h2c == _BCD_T_1[6:0] ? 8'h44 : _GEN_49; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_51 = 7'h2d == _BCD_T_1[6:0] ? 8'h45 : _GEN_50; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_52 = 7'h2e == _BCD_T_1[6:0] ? 8'h46 : _GEN_51; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_53 = 7'h2f == _BCD_T_1[6:0] ? 8'h47 : _GEN_52; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_54 = 7'h30 == _BCD_T_1[6:0] ? 8'h48 : _GEN_53; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_55 = 7'h31 == _BCD_T_1[6:0] ? 8'h49 : _GEN_54; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_56 = 7'h32 == _BCD_T_1[6:0] ? 8'h50 : _GEN_55; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_57 = 7'h33 == _BCD_T_1[6:0] ? 8'h51 : _GEN_56; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_58 = 7'h34 == _BCD_T_1[6:0] ? 8'h52 : _GEN_57; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_59 = 7'h35 == _BCD_T_1[6:0] ? 8'h53 : _GEN_58; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_60 = 7'h36 == _BCD_T_1[6:0] ? 8'h54 : _GEN_59; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_61 = 7'h37 == _BCD_T_1[6:0] ? 8'h55 : _GEN_60; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_62 = 7'h38 == _BCD_T_1[6:0] ? 8'h56 : _GEN_61; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_63 = 7'h39 == _BCD_T_1[6:0] ? 8'h57 : _GEN_62; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_64 = 7'h3a == _BCD_T_1[6:0] ? 8'h58 : _GEN_63; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_65 = 7'h3b == _BCD_T_1[6:0] ? 8'h59 : _GEN_64; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_66 = 7'h3c == _BCD_T_1[6:0] ? 8'h60 : _GEN_65; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_67 = 7'h3d == _BCD_T_1[6:0] ? 8'h61 : _GEN_66; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_68 = 7'h3e == _BCD_T_1[6:0] ? 8'h62 : _GEN_67; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_69 = 7'h3f == _BCD_T_1[6:0] ? 8'h63 : _GEN_68; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_70 = 7'h40 == _BCD_T_1[6:0] ? 8'h64 : _GEN_69; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_71 = 7'h41 == _BCD_T_1[6:0] ? 8'h65 : _GEN_70; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_72 = 7'h42 == _BCD_T_1[6:0] ? 8'h66 : _GEN_71; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_73 = 7'h43 == _BCD_T_1[6:0] ? 8'h67 : _GEN_72; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_74 = 7'h44 == _BCD_T_1[6:0] ? 8'h68 : _GEN_73; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_75 = 7'h45 == _BCD_T_1[6:0] ? 8'h69 : _GEN_74; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_76 = 7'h46 == _BCD_T_1[6:0] ? 8'h70 : _GEN_75; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_77 = 7'h47 == _BCD_T_1[6:0] ? 8'h71 : _GEN_76; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_78 = 7'h48 == _BCD_T_1[6:0] ? 8'h72 : _GEN_77; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_79 = 7'h49 == _BCD_T_1[6:0] ? 8'h73 : _GEN_78; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_80 = 7'h4a == _BCD_T_1[6:0] ? 8'h74 : _GEN_79; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_81 = 7'h4b == _BCD_T_1[6:0] ? 8'h75 : _GEN_80; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_82 = 7'h4c == _BCD_T_1[6:0] ? 8'h76 : _GEN_81; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_83 = 7'h4d == _BCD_T_1[6:0] ? 8'h77 : _GEN_82; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_84 = 7'h4e == _BCD_T_1[6:0] ? 8'h78 : _GEN_83; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_85 = 7'h4f == _BCD_T_1[6:0] ? 8'h79 : _GEN_84; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_86 = 7'h50 == _BCD_T_1[6:0] ? 8'h80 : _GEN_85; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_87 = 7'h51 == _BCD_T_1[6:0] ? 8'h81 : _GEN_86; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_88 = 7'h52 == _BCD_T_1[6:0] ? 8'h82 : _GEN_87; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_89 = 7'h53 == _BCD_T_1[6:0] ? 8'h83 : _GEN_88; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_90 = 7'h54 == _BCD_T_1[6:0] ? 8'h84 : _GEN_89; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_91 = 7'h55 == _BCD_T_1[6:0] ? 8'h85 : _GEN_90; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_92 = 7'h56 == _BCD_T_1[6:0] ? 8'h86 : _GEN_91; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_93 = 7'h57 == _BCD_T_1[6:0] ? 8'h87 : _GEN_92; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_94 = 7'h58 == _BCD_T_1[6:0] ? 8'h88 : _GEN_93; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_95 = 7'h59 == _BCD_T_1[6:0] ? 8'h89 : _GEN_94; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_96 = 7'h5a == _BCD_T_1[6:0] ? 8'h90 : _GEN_95; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_97 = 7'h5b == _BCD_T_1[6:0] ? 8'h91 : _GEN_96; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_98 = 7'h5c == _BCD_T_1[6:0] ? 8'h92 : _GEN_97; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_99 = 7'h5d == _BCD_T_1[6:0] ? 8'h93 : _GEN_98; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_100 = 7'h5e == _BCD_T_1[6:0] ? 8'h94 : _GEN_99; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_101 = 7'h5f == _BCD_T_1[6:0] ? 8'h95 : _GEN_100; // @[archive/design/BCD.scala 41:{7,7}]
  wire [7:0] _GEN_102 = 7'h60 == _BCD_T_1[6:0] ? 8'h96 : _GEN_101; // @[archive/design/BCD.scala 41:{7,7}]
  wire [3:0] _GEN_106 = _T_4 ? BCD[7:4] : 4'h0; // @[archive/design/BCD.scala 44:20 48:19 43:24]
  wire [3:0] _GEN_107 = _T_3 ? BCD[3:0] : _GEN_106; // @[archive/design/BCD.scala 44:20 47:19]
  wire [3:0] _GEN_108 = _T_2 ? BCD[7:4] : _GEN_107; // @[archive/design/BCD.scala 44:20 46:19]
  SevenSegDec decoder ( // @[archive/design/BCD.scala 14:23]
    .io_in(decoder_io_in),
    .io_out(decoder_io_out)
  );
  assign io_seg = ~decoder_io_out; // @[archive/design/BCD.scala 52:13]
  assign io_an = ~select; // @[archive/design/BCD.scala 53:12]
  assign decoder_io_in = _T_1 ? BCD[3:0] : _GEN_108; // @[archive/design/BCD.scala 44:20 45:19]
  always @(posedge clock) begin
    if (reset) begin // @[archive/design/BCD.scala 18:25]
      countReg <= 2'h0; // @[archive/design/BCD.scala 18:25]
    end else if (countMax == 17'h186a0) begin // @[archive/design/BCD.scala 22:33]
      countReg <= _countReg_T_1; // @[archive/design/BCD.scala 23:14]
    end
    if (reset) begin // @[archive/design/BCD.scala 19:25]
      countMax <= 17'h0; // @[archive/design/BCD.scala 19:25]
    end else if (countMax == 17'h186a0) begin // @[archive/design/BCD.scala 22:33]
      countMax <= 17'h0; // @[archive/design/BCD.scala 24:14]
    end else begin
      countMax <= _countMax_T_1; // @[archive/design/BCD.scala 21:12]
    end
    if (reset) begin // @[archive/design/BCD.scala 40:20]
      BCD <= 8'h0; // @[archive/design/BCD.scala 40:20]
    end else if (7'h63 == _BCD_T_1[6:0]) begin // @[archive/design/BCD.scala 41:7]
      BCD <= 8'h99; // @[archive/design/BCD.scala 41:7]
    end else if (7'h62 == _BCD_T_1[6:0]) begin // @[archive/design/BCD.scala 41:7]
      BCD <= 8'h98; // @[archive/design/BCD.scala 41:7]
    end else if (7'h61 == _BCD_T_1[6:0]) begin // @[archive/design/BCD.scala 41:7]
      BCD <= 8'h97; // @[archive/design/BCD.scala 41:7]
    end else begin
      BCD <= _GEN_102;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  countReg = _RAND_0[1:0];
  _RAND_1 = {1{`RANDOM}};
  countMax = _RAND_1[16:0];
  _RAND_2 = {1{`RANDOM}};
  BCD = _RAND_2[7:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module VendingMachine(
  input         clock,
  input         reset,
  input  [4:0]  io_price, // @[archive/design/VendingMachine.scala 6:14]
  input         io_coin2, // @[archive/design/VendingMachine.scala 6:14]
  input         io_coin5, // @[archive/design/VendingMachine.scala 6:14]
  input         io_buy, // @[archive/design/VendingMachine.scala 6:14]
  input         io_refill, // @[archive/design/VendingMachine.scala 6:14]
  output [13:0] io_lights, // @[archive/design/VendingMachine.scala 6:14]
  output        io_releaseCan, // @[archive/design/VendingMachine.scala 6:14]
  output        io_alarm, // @[archive/design/VendingMachine.scala 6:14]
  output [6:0]  io_seg, // @[archive/design/VendingMachine.scala 6:14]
  output [3:0]  io_an // @[archive/design/VendingMachine.scala 6:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_REG_INIT
  wire  fsm_clock; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_reset; // @[archive/design/VendingMachine.scala 22:19]
  wire [4:0] fsm_io_price; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_coin2; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_coin5; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_buy; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_releaseCan; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_alarm; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_refill; // @[archive/design/VendingMachine.scala 22:19]
  wire [6:0] fsm_io_sum; // @[archive/design/VendingMachine.scala 22:19]
  wire [6:0] fsm_io_newSum; // @[archive/design/VendingMachine.scala 22:19]
  wire [13:0] fsm_io_lights; // @[archive/design/VendingMachine.scala 22:19]
  wire  fsm_io_isEnough; // @[archive/design/VendingMachine.scala 22:19]
  wire  dispTxt_clock; // @[archive/design/VendingMachine.scala 36:23]
  wire  dispTxt_reset; // @[archive/design/VendingMachine.scala 36:23]
  wire  dispTxt_io_active; // @[archive/design/VendingMachine.scala 36:23]
  wire [6:0] dispTxt_io_seg; // @[archive/design/VendingMachine.scala 36:23]
  wire [3:0] dispTxt_io_an; // @[archive/design/VendingMachine.scala 36:23]
  wire  BCD_clock; // @[archive/design/VendingMachine.scala 40:19]
  wire  BCD_reset; // @[archive/design/VendingMachine.scala 40:19]
  wire [7:0] BCD_io_sum; // @[archive/design/VendingMachine.scala 40:19]
  wire [7:0] BCD_io_price; // @[archive/design/VendingMachine.scala 40:19]
  wire [6:0] BCD_io_seg; // @[archive/design/VendingMachine.scala 40:19]
  wire [3:0] BCD_io_an; // @[archive/design/VendingMachine.scala 40:19]
  reg [6:0] sum; // @[archive/design/VendingMachine.scala 19:20]
  FSM fsm ( // @[archive/design/VendingMachine.scala 22:19]
    .clock(fsm_clock),
    .reset(fsm_reset),
    .io_price(fsm_io_price),
    .io_coin2(fsm_io_coin2),
    .io_coin5(fsm_io_coin5),
    .io_buy(fsm_io_buy),
    .io_releaseCan(fsm_io_releaseCan),
    .io_alarm(fsm_io_alarm),
    .io_refill(fsm_io_refill),
    .io_sum(fsm_io_sum),
    .io_newSum(fsm_io_newSum),
    .io_lights(fsm_io_lights),
    .io_isEnough(fsm_io_isEnough)
  );
  dispTxt dispTxt ( // @[archive/design/VendingMachine.scala 36:23]
    .clock(dispTxt_clock),
    .reset(dispTxt_reset),
    .io_active(dispTxt_io_active),
    .io_seg(dispTxt_io_seg),
    .io_an(dispTxt_io_an)
  );
  BCD BCD ( // @[archive/design/VendingMachine.scala 40:19]
    .clock(BCD_clock),
    .reset(BCD_reset),
    .io_sum(BCD_io_sum),
    .io_price(BCD_io_price),
    .io_seg(BCD_io_seg),
    .io_an(BCD_io_an)
  );
  assign io_lights = fsm_io_lights; // @[archive/design/VendingMachine.scala 47:13]
  assign io_releaseCan = fsm_io_releaseCan; // @[archive/design/VendingMachine.scala 45:17]
  assign io_alarm = fsm_io_alarm; // @[archive/design/VendingMachine.scala 46:12]
  assign io_seg = sum == 7'h0 & BCD_io_price == 8'h0 ? dispTxt_io_seg : BCD_io_seg; // @[archive/design/VendingMachine.scala 50:45 52:12 55:12]
  assign io_an = sum == 7'h0 & BCD_io_price == 8'h0 ? dispTxt_io_an : BCD_io_an; // @[archive/design/VendingMachine.scala 50:45 53:11 56:11]
  assign fsm_clock = clock;
  assign fsm_reset = reset;
  assign fsm_io_price = io_price; // @[archive/design/VendingMachine.scala 27:16]
  assign fsm_io_coin2 = io_coin2; // @[archive/design/VendingMachine.scala 25:16]
  assign fsm_io_coin5 = io_coin5; // @[archive/design/VendingMachine.scala 26:16]
  assign fsm_io_buy = io_buy; // @[archive/design/VendingMachine.scala 28:14]
  assign fsm_io_refill = io_refill; // @[archive/design/VendingMachine.scala 29:17]
  assign fsm_io_sum = sum; // @[archive/design/VendingMachine.scala 33:14]
  assign dispTxt_clock = clock;
  assign dispTxt_reset = reset;
  assign dispTxt_io_active = sum == 7'h0 & BCD_io_price == 8'h0; // @[archive/design/VendingMachine.scala 50:20]
  assign BCD_clock = clock;
  assign BCD_reset = reset;
  assign BCD_io_sum = {{1'd0}, sum}; // @[archive/design/VendingMachine.scala 41:14]
  assign BCD_io_price = {{3'd0}, io_price}; // @[archive/design/VendingMachine.scala 42:16]
  always @(posedge clock) begin
    if (reset) begin // @[archive/design/VendingMachine.scala 19:20]
      sum <= 7'h0; // @[archive/design/VendingMachine.scala 19:20]
    end else begin
      sum <= fsm_io_newSum; // @[archive/design/VendingMachine.scala 32:7]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  sum = _RAND_0[6:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
