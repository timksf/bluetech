package oddr;

import CellIfc :: *;

//ECP5 ODDRX1F, D0 is driven in the high and D1 in the low phase
import "BVI" ODDRX1F =
module oddrx1f_raw#(Bit#(1) d0, Bit#(1) d1)(ReadOnly#(Bit#(1)));
    default_clock clk(SCLK, (*unused*) clk_gate);
    default_reset rst();

    port RST = 1'b0;
    port D0  = d0;
    port D1  = d1;
    method Q _read clocked_by(no_clock) reset_by(no_reset);

    schedule _read CF _read;
endmodule

module oddr(Oddr_ifc);
    Wire#(Bit#(1)) w_rise <- mkDWire(0);
    Wire#(Bit#(1)) w_fall <- mkDWire(0);
    let i_oddr <- oddrx1f_raw(w_rise, w_fall);

    method Action write(Bit#(1) rise, Bit#(1) fall);
        w_rise <= rise;
        w_fall <= fall;
    endmethod
    method q = i_oddr;
endmodule

endpackage
