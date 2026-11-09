package sram_2p;

import BRAMCore :: *;

//dual port RAM with 2^aw words, both ports read and write in the current clock,
//port behaviour as in sram_1p
module sram_2p(BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)));
    BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)) i_ram <- mkBRAMCore2(valueOf(TExp#(aw)), False);
    return i_ram;
endmodule

endpackage
