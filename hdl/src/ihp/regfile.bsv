package regfile;

import RegFile :: *;
import Vector :: *;

interface RegFileRaw_ifc#(numeric type aw, numeric type dw);
    method Action upd(Bit#(aw) addr, Bit#(dw) d);
    method Bit#(TMul#(TExp#(aw), dw)) words;
endinterface

//latch array of regfile_latch_ihp.v in the rtl folder of each IHP process, with all words on one output, the read muxes are logic
import "BVI" regfile_latch_ihp =
module regfile_raw(RegFileRaw_ifc#(aw, dw));
    parameter AW = valueOf(aw);
    parameter DW = valueOf(dw);

    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset no_reset;

    method upd(ADDR_IN, D_IN) enable(WE);
    method Q words;

    schedule words CF words;
    schedule words SB upd;
    schedule upd C upd;
endmodule

/*
 * Standard cell memory for sizes below an SRAM macro (about 1 kbit, or several read ports): one latch per bit, one
 * clock gate per word, the write data in dw flops. About half the area of flops with enables.
 * The written word passes its latch in the first half of the cycle after upd, so a read of it in that cycle is a
 * path of flop, latch and read mux.
 */
module regfile(RegFile#(Bit#(aw), Bit#(dw)));
    RegFileRaw_ifc#(aw, dw) i_file <- regfile_raw;

    Vector#(TExp#(aw), Bit#(dw)) words = unpack(i_file.words);

    method upd = i_file.upd;
    method Bit#(dw) sub(Bit#(aw) addr) = words[addr];
endmodule

endpackage
