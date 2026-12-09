package iserdese2;

import Clocks :: *;

//7-series input deserializer in NETWORKING mode, DDR 1:8, fed by an IDELAYE2 through DDLY. CLK and CLKB both connect
//to the BUFIO clock, CLKB is inverted with IS_CLKB_INVERTED. The current clock is CLKDIV, normally a BUFR dividing
//the same source by four. q is {Q1 .. Q8}: Q8 holds the earliest bit, so a link sending LSB first appears with its
//first bit in q[0].
(* always_ready *)
interface ISERDESE2_Ddr8_ifc;
    (* always_enabled *)
    method Action  ddly(Bit#(1) b);     //from IDELAYE2 DATAOUT
    method Action  bitslip;
    method Bit#(8) q;
endinterface

interface ISERDESE2Raw_ifc;
    method Action  ddly(Bit#(1) b);
    method Action  bitslip;
    method Bit#(1) q1;
    method Bit#(1) q2;
    method Bit#(1) q3;
    method Bit#(1) q4;
    method Bit#(1) q5;
    method Bit#(1) q6;
    method Bit#(1) q7;
    method Bit#(1) q8;
endinterface

//rst_high is an active-high reset synchronous to clkdiv, as the primitive expects
import "BVI" ISERDESE2 =
module iserdese2_ddr8_raw#(Clock clk_io, Reset rst_high)(ISERDESE2Raw_ifc);
    parameter DATA_RATE         = "DDR";
    parameter DATA_WIDTH        = 8;
    parameter INTERFACE_TYPE    = "NETWORKING";
    parameter IOBDELAY          = "IFD";
    parameter NUM_CE            = 1;
    parameter OFB_USED          = "FALSE";
    parameter SERDES_MODE       = "MASTER";
    parameter DYN_CLKDIV_INV_EN = "FALSE";
    parameter DYN_CLK_INV_EN    = "FALSE";
    parameter IS_CLKB_INVERTED  = 1'b1;

    default_clock clkdiv(CLKDIV, (*unused*) clkdiv_gate);
    input_clock clk(CLK, (*unused*) clk_gate)    = clk_io;
    input_clock clkb(CLKB, (*unused*) clkb_gate) = clk_io;
    default_reset rst(RST) = rst_high;

    port CE1          = Bit#(1)'(1);
    port CE2          = Bit#(1)'(1);
    port CLKDIVP      = Bit#(1)'(0);
    port OCLK         = Bit#(1)'(0);
    port OCLKB        = Bit#(1)'(0);
    port D            = Bit#(1)'(0);
    port OFB          = Bit#(1)'(0);
    port DYNCLKDIVSEL = Bit#(1)'(0);
    port DYNCLKSEL    = Bit#(1)'(0);
    port SHIFTIN1     = Bit#(1)'(0);
    port SHIFTIN2     = Bit#(1)'(0);

    method ddly(DDLY) enable((*inhigh*) EN_ddly) reset_by(no_reset);
    method bitslip() enable(BITSLIP) reset_by(no_reset);

    method Q1 q1 reset_by(no_reset);
    method Q2 q2 reset_by(no_reset);
    method Q3 q3 reset_by(no_reset);
    method Q4 q4 reset_by(no_reset);
    method Q5 q5 reset_by(no_reset);
    method Q6 q6 reset_by(no_reset);
    method Q7 q7 reset_by(no_reset);
    method Q8 q8 reset_by(no_reset);

    schedule (ddly, bitslip, q1, q2, q3, q4, q5, q6, q7, q8) CF (ddly, q1, q2, q3, q4, q5, q6, q7, q8);
    schedule bitslip C bitslip;
endmodule

//the current clock is CLKDIV and the current reset (active low) is inverted for RST
module iserdese2_ddr8#(Clock clk_io)(ISERDESE2_Ddr8_ifc);
    let rst      <- exposeCurrentReset;
    let rst_high <- mkResetInverter(rst);
    let i_ser    <- iserdese2_ddr8_raw(clk_io, rst_high);

    method ddly(b) = i_ser.ddly(b);
    method bitslip = i_ser.bitslip;
    method q       = { i_ser.q1, i_ser.q2, i_ser.q3, i_ser.q4, i_ser.q5, i_ser.q6, i_ser.q7, i_ser.q8 };
endmodule

endpackage
