package iddr;

import CellIfc :: *;

//7 series IDDR, SAME_EDGE_PIPELINED presents both samples after the next rising edge
import "BVI" IDDR =
module iddr#(Bit#(1) d)(Iddr_ifc);
    parameter DDR_CLK_EDGE = "SAME_EDGE_PIPELINED";
    parameter INIT_Q1      = 1'b0;
    parameter INIT_Q2      = 1'b0;
    parameter SRTYPE       = "SYNC";

    default_clock clk(C, (*unused*) clk_gate);
    default_reset rst();

    port CE = 1'b1;
    port D  = d;
    port R  = 1'b0;
    port S  = 1'b0;
    method Q1 rise;
    method Q2 fall;

    schedule (rise, fall) CF (rise, fall);
endmodule

endpackage
