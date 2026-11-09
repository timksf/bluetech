package iddr;

import CellIfc :: *;

//behavioural DDR input in common/rtl/iddr_generic.v, not simulated by bluesim
import "BVI" iddr_generic =
module iddr#(Bit#(1) d)(Iddr_ifc);
    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset rst();

    port D = d;
    method Q_RISE rise;
    method Q_FALL fall;

    schedule (rise, fall) CF (rise, fall);
endmodule

endpackage
