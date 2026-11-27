package sram_2p;

import BRAMCore :: *;

/*
 * The ICsprout SRAM compiler only makes single port macros. Two single port macros cannot emulate
 * a true dual port RAM (two writes in one cycle need two write ports in each copy), so sram_2p is
 * an elaboration error; build ping-pong or FIFO buffers from sram_1p instead.
 */
module sram_2p(BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)));
    errorM("sram_2p: ICsprout has no dual port SRAM macros, use sram_1p");
    BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)) i_ram = ?;
    return i_ram;
endmodule

endpackage
