package regfile;

import RegFile :: *;

//small memory with 2^aw words: a write shows from the next cycle on, sub reads in the same cycle and may be
//called several times per cycle, no reset, words read undefined before their first write
module regfile(RegFile#(Bit#(aw), Bit#(dw)));
    RegFile#(Bit#(aw), Bit#(dw)) i_file <- mkRegFileFull;
    return i_file;
endmodule

endpackage
