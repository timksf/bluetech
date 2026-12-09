package sram_1p;

import BRAMCore :: *;

//icsprout has no SRAM macros in this library, regfile covers small memories
module sram_1p(BRAM_PORT#(Bit#(aw), Bit#(dw)));
    errorM("sram_1p: no ICsprout SRAM macros, use regfile for small memories");
    BRAM_PORT#(Bit#(aw), Bit#(dw)) i_ram = ?;
    return i_ram;
endmodule

endpackage
