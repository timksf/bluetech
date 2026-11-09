package sram_2p;

import BRAMCore :: *;

//IHP sg13g2_sram two port macros through ihp_sg13g2/rtl/sram_2p_ihp.v, both ports in the current clock
//sizes (words x bits): 64x32, 256x8, 256x16, 256x32, 512x8, 512x16, 512x32, 1024x16, 1024x32
function Bool supported(Integer aw, Integer dw) =
        (aw == 6 && dw == 32) ||
        (aw == 8 && dw == 8) ||
        (aw == 8 && dw == 16) ||
        (aw == 8 && dw == 32) ||
        (aw == 9 && dw == 8) ||
        (aw == 9 && dw == 16) ||
        (aw == 9 && dw == 32) ||
        (aw == 10 && dw == 16) ||
        (aw == 10 && dw == 32);

import "BVI" sram_2p_ihp =
module sram_2p_raw(BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)));
    parameter AW = valueOf(aw);
    parameter DW = valueOf(dw);

    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset no_reset;

    interface BRAM_PORT a;
        method put(A_WEN, A_ADDR, A_DIN) enable(A_MEN);
        method A_DOUT read;
    endinterface
    interface BRAM_PORT b;
        method put(B_WEN, B_ADDR, B_DIN) enable(B_MEN);
        method B_DOUT read;
    endinterface

    schedule a.read CF (a.put, a.read, b.put, b.read);
    schedule b.read CF (b.put, b.read, a.put);
    schedule a.put C a.put;
    schedule b.put C b.put;
    schedule a.put CF b.put;
endmodule

module sram_2p(BRAM_DUAL_PORT#(Bit#(aw), Bit#(dw)));
    if(!supported(valueOf(aw), valueOf(dw)))
        errorM("sram_2p: no sg13g2 macro with " + integerToString(2 ** valueOf(aw)) + "x" +
               integerToString(valueOf(dw)) + ", sizes: 64x32, 256x8, 256x16, 256x32, 512x8, 512x16, 512x32, 1024x16, 1024x32");
    let i_ram <- sram_2p_raw;
    return i_ram;
endmodule

endpackage
