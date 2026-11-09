package oddr;

import CellIfc :: *;

//behavioural DDR output in common/rtl/oddr_generic.v, not simulated by bluesim
//one cycle more latency than the FPGA primitives, glitch free for constant inputs
import "BVI" oddr_generic =
module oddr_generic_raw#(Bit#(1) d_rise, Bit#(1) d_fall)(ReadOnly#(Bit#(1)));
    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset rst();

    port D_RISE = d_rise;
    port D_FALL = d_fall;
    method Q _read clocked_by(no_clock) reset_by(no_reset);

    schedule _read CF _read;
endmodule

module oddr(Oddr_ifc);
    Wire#(Bit#(1)) w_rise <- mkDWire(0);
    Wire#(Bit#(1)) w_fall <- mkDWire(0);
    let i_oddr <- oddr_generic_raw(w_rise, w_fall);

    method Action write(Bit#(1) rise, Bit#(1) fall);
        w_rise <= rise;
        w_fall <= fall;
    endmethod
    method q = i_oddr;
endmodule

endpackage
