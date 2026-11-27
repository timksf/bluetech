package oddr;

import CellIfc :: *;
import ics55_stdcell :: *;

/*
 * DDR output from cells, the structure of common/rtl/oddr_generic.v: rise and fall are sampled on
 * the rising edge and driven one cycle later, rise while the clock is high and fall while it is low.
 * The clock selects a mux cell whose inputs only change while they are not selected.
 */
module oddr(Oddr_ifc);
    Wire#(Bit#(1)) w_rise <- mkDWire(0);
    Wire#(Bit#(1)) w_fall <- mkDWire(0);

    let i_rise     <- ics55_dff(w_rise);
    let i_fall     <- ics55_dff(w_fall);
    let i_fall_pos <- ics55_dff(i_fall);
    let i_rise_neg <- ics55_dffn(i_rise);
    let i_mux      <- ics55_clksel(i_fall_pos, i_rise_neg);

    method Action write(Bit#(1) rise, Bit#(1) fall);
        w_rise <= rise;
        w_fall <= fall;
    endmethod
    method q = i_mux;
endmodule

endpackage
