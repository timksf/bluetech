package oddr;

import CellIfc :: *;

//7 series ODDR, SAME_EDGE samples D1 and D2 on the rising edge
import "BVI" ODDR =
module oddr_raw#(Bit#(1) d1, Bit#(1) d2)(ReadOnly#(Bit#(1)));
    parameter DDR_CLK_EDGE = "SAME_EDGE";
    parameter INIT         = 1'b0;
    parameter SRTYPE       = "SYNC";

    default_clock clk(C, (*unused*) clk_gate);
    default_reset rst();

    port CE = 1'b1;
    port D1 = d1;
    port D2 = d2;
    port R  = 1'b0;
    port S  = 1'b0;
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
