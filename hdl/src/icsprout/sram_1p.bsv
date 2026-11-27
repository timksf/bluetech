package sram_1p;

import BRAMCore :: *;

/*
 * ICsprout ics55_ecos_sram macros from the ECOS Factory SRAM compiler through rtl/sram_1p_icsprout.v,
 * word write, balanced VT, no power ring; the same macros serve ics55v1 and ics55v2.
 * The macro files are not in this repository, sram/README.md lists them and how to regenerate them.
 */
//sizes (words x bits): 64x16, 64x64, 128x32, 256x8, 256x16, 256x32, 256x48, 256x64, 512x8, 512x16, 512x32, 512x64, 1024x8, 1024x16, 1024x32, 1024x64, 2048x32, 2048x64, 4096x8, 4096x16
function Bool supported(Integer aw, Integer dw) =
        (aw == 6 && dw == 16) ||
        (aw == 6 && dw == 64) ||
        (aw == 7 && dw == 32) ||
        (aw == 8 && dw == 8) ||
        (aw == 8 && dw == 16) ||
        (aw == 8 && dw == 32) ||
        (aw == 8 && dw == 48) ||
        (aw == 8 && dw == 64) ||
        (aw == 9 && dw == 8) ||
        (aw == 9 && dw == 16) ||
        (aw == 9 && dw == 32) ||
        (aw == 9 && dw == 64) ||
        (aw == 10 && dw == 8) ||
        (aw == 10 && dw == 16) ||
        (aw == 10 && dw == 32) ||
        (aw == 10 && dw == 64) ||
        (aw == 11 && dw == 32) ||
        (aw == 11 && dw == 64) ||
        (aw == 12 && dw == 8) ||
        (aw == 12 && dw == 16);

import "BVI" sram_1p_icsprout =
module sram_1p_raw(BRAM_PORT#(Bit#(aw), Bit#(dw)));
    parameter AW = valueOf(aw);
    parameter DW = valueOf(dw);

    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset no_reset;

    method put(A_WEN, A_ADDR, A_DIN) enable(A_MEN);
    method A_DOUT read;

    schedule (put, read) CF read;
    schedule put C put;
endmodule

module sram_1p(BRAM_PORT#(Bit#(aw), Bit#(dw)));
    if(!supported(valueOf(aw), valueOf(dw)))
        errorM("sram_1p: no ICsprout macro with " + integerToString(2 ** valueOf(aw)) + "x" +
               integerToString(valueOf(dw)) + ", sizes: 64x16, 64x64, 128x32, 256x8, 256x16, 256x32, 256x48, 256x64, 512x8, 512x16, 512x32, 512x64, 1024x8, 1024x16, 1024x32, 1024x64, 2048x32, 2048x64, 4096x8, 4096x16");
    let i_ram <- sram_1p_raw;
    return i_ram;
endmodule

endpackage
