package sram_1p;

import BRAMCore :: *;

//single port RAM with 2^aw words, read data one cycle after put and held until the next put,
//a write also returns the written data
module sram_1p(BRAM_PORT#(Bit#(aw), Bit#(dw)));
    BRAM_PORT#(Bit#(aw), Bit#(dw)) i_ram <- mkBRAMCore1(valueOf(TExp#(aw)), False);
    return i_ram;
endmodule

endpackage
