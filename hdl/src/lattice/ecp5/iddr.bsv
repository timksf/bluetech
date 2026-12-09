package iddr;

import CellIfc :: *;

//ECP5 IDDRX1F, Q0 is the rising and Q1 the falling edge sample
import "BVI" IDDRX1F =
module iddr#(Bit#(1) d)(Iddr_ifc);
    default_clock clk(SCLK, (*unused*) clk_gate);
    default_reset rst();

    port RST = 1'b0;
    port D   = d;
    method Q0 rise;
    method Q1 fall;

    schedule (rise, fall) CF (rise, fall);
endmodule

endpackage
