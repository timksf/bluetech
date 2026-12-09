package oserdes;

import Vector :: *;
import Clocks :: *;

import CellIfc :: *;
import oddr :: *;

/*
 * Serializer from the oddr cell: the word crosses into the fast clock domain and a gearbox of n/2 phases sends
 * two bits per fast cycle, so it works with any technology's oddr at moderate rates. The word clock is the
 * current clock, clk_fast must be n/2 times as fast and phase aligned, so the word register changes on an edge
 * both clocks share and the null crossing is safe.
 */
module oserdes#(Clock clk_fast)(Oserdes_ifc#(n));
    Integer phases = valueOf(n) / 2;
    if(valueOf(n) < 2 || valueOf(n) % 2 != 0)
        errorM("oserdes: the word width must be even");

    Wire#(Bit#(n)) w_word   <- mkDWire(0);
    Reg#(Bit#(n))  rg_word  <- mkReg(0);
    Reset          rst_fast <- mkAsyncResetFromCR(2, clk_fast);

    ReadOnly#(Bit#(n)) w_cross <- mkNullCrossingWire(clk_fast, rg_word);
    Reg#(UInt#(8))     rg_ph   <- mkReg(0, clocked_by clk_fast, reset_by rst_fast);
    Reg#(Bit#(n))      rg_sh   <- mkReg(0, clocked_by clk_fast, reset_by rst_fast);
    Oddr_ifc           i_oddr  <- oddr(clocked_by clk_fast, reset_by rst_fast);

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_capture;
        rg_word <= w_word;
    endrule

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_shift;
        Bit#(n) s = rg_ph == 0 ? w_cross : rg_sh;
        rg_ph <= rg_ph == fromInteger(phases - 1) ? 0 : rg_ph + 1;
        rg_sh <= s >> 2;
        i_oddr.write(s[0], s[1]);
    endrule

    method Action write(Bit#(n) d);
        w_word <= d;
    endmethod
    method q = i_oddr.q;
endmodule

endpackage
