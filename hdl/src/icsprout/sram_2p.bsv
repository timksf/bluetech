package sram_2p;

import BRAMCore :: *;

//icsprout has no SRAM macros in this library, regfile covers small memories
module sram_2p(BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)));
    errorM("sram_2p: no ICsprout SRAM macros, use regfile for small memories");
    BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)) i_ram = ?;
    return i_ram;
endmodule

endpackage
