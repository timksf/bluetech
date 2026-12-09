package diff_out;

import Clocks :: *;

import CellIfc :: *;
import ClockWires :: *;

//differential output, the generic version drives d and its inverse
module diff_out#(Bit#(n) d)(DiffOut_ifc#(n));
    Clock              clk <- exposeCurrentClock;
    ReadOnly#(Bit#(n)) i_p <- pin_value(clk, d);
    ReadOnly#(Bit#(n)) i_n <- pin_value(clk, ~d);

    method p = i_p;
    method n = i_n;
endmodule

endpackage
