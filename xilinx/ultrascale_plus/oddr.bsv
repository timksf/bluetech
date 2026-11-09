package oddr;

import CellIfc :: *;

//UltraScale+ ODDRE1, D1 and D2 are sampled on the rising edge
import "BVI" ODDRE1 =
module oddr_raw#(Bit#(1) d1, Bit#(1) d2)(ReadOnly#(Bit#(1)));
    parameter SIM_DEVICE = "ULTRASCALE_PLUS";
    parameter SRVAL      = 1'b0;

    default_clock clk(C, (*unused*) clk_gate);
    default_reset rst();

    port D1 = d1;
    port D2 = d2;
    port SR = 1'b0;
    method Q _read clocked_by(no_clock) reset_by(no_reset);

    schedule _read CF _read;
endmodule

module oddr(Oddr_ifc);
    Wire#(Bit#(1)) w_rise <- mkDWire(0);
    Wire#(Bit#(1)) w_fall <- mkDWire(0);
    let i_oddr <- oddr_raw(w_rise, w_fall);

    method Action write(Bit#(1) rise, Bit#(1) fall);
        w_rise <= rise;
        w_fall <= fall;
    endmethod
    method q = i_oddr;
endmodule

endpackage
