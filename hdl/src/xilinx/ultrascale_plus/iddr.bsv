package iddr;

import CellIfc :: *;

//UltraScale+ IDDRE1, CB is the same clock inverted through IS_CB_INVERTED,
//SAME_EDGE_PIPELINED presents both samples after the next rising edge
import "BVI" IDDRE1 =
module iddre1_raw#(Clock clk_b, Bit#(1) d)(Iddr_ifc);
    parameter DDR_CLK_EDGE   = "SAME_EDGE_PIPELINED";
    parameter IS_CB_INVERTED = 1'b1;
    parameter IS_C_INVERTED  = 1'b0;

    default_clock clk(C, (*unused*) clk_gate);
    default_reset rst();
    input_clock clk_b(CB, (*unused*) clk_b_gate) = clk_b;

    port D = d;
    port R = 1'b0;
    method Q1 rise;
    method Q2 fall;

    schedule (rise, fall) CF (rise, fall);
endmodule

module iddr#(Bit#(1) d)(Iddr_ifc);
    Clock clk <- exposeCurrentClock;
    let i_iddr <- iddre1_raw(clk, d);
    return i_iddr;
endmodule

endpackage
