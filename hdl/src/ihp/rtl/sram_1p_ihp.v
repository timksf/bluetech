// generated from the IHP-Open-PDK sg13g2_sram macro list, selects the macro matching AW x DW
// REN is tied high so a write also returns the written data, *_DLY must be tied high,
// the bit mask enables all bits and BIST is disabled
// one flat generate block per size: the macro instance is always <instance>.g_<words>x<bits>.i_ram
module sram_1p_ihp #(parameter AW = 8, parameter DW = 32) (
    input CLK,
    input A_MEN,
    input A_WEN,
    input [AW-1:0] A_ADDR,
    input [DW-1:0] A_DIN,
    output [DW-1:0] A_DOUT
);
    localparam SUPPORTED = (AW == 6 && DW == 16) ||
        (AW == 6 && DW == 64) ||
        (AW == 8 && DW == 8) ||
        (AW == 8 && DW == 16) ||
        (AW == 8 && DW == 32) ||
        (AW == 8 && DW == 48) ||
        (AW == 8 && DW == 64) ||
        (AW == 9 && DW == 8) ||
        (AW == 9 && DW == 16) ||
        (AW == 9 && DW == 32) ||
        (AW == 9 && DW == 64) ||
        (AW == 10 && DW == 8) ||
        (AW == 10 && DW == 16) ||
        (AW == 10 && DW == 32) ||
        (AW == 10 && DW == 64) ||
        (AW == 11 && DW == 32) ||
        (AW == 11 && DW == 64) ||
        (AW == 12 && DW == 8) ||
        (AW == 12 && DW == 16) ||
        (AW == 13 && DW == 32);

    generate
        if (AW == 6 && DW == 16) begin : g_64x16
            RM_IHPSG13_1P_64x16_c2 i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT)
            );
        end
        if (AW == 6 && DW == 64) begin : g_64x64
            RM_IHPSG13_1P_64x64_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 8 && DW == 8) begin : g_256x8
            RM_IHPSG13_1P_256x8_c3_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 8 && DW == 16) begin : g_256x16
            RM_IHPSG13_1P_256x16_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 8 && DW == 32) begin : g_256x32
            RM_IHPSG13_1P_256x32_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 8 && DW == 48) begin : g_256x48
            RM_IHPSG13_1P_256x48_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 8 && DW == 64) begin : g_256x64
            RM_IHPSG13_1P_256x64_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 9 && DW == 8) begin : g_512x8
            RM_IHPSG13_1P_512x8_c3_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 9 && DW == 16) begin : g_512x16
            RM_IHPSG13_1P_512x16_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 9 && DW == 32) begin : g_512x32
            RM_IHPSG13_1P_512x32_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 9 && DW == 64) begin : g_512x64
            RM_IHPSG13_1P_512x64_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 10 && DW == 8) begin : g_1024x8
            RM_IHPSG13_1P_1024x8_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 10 && DW == 16) begin : g_1024x16
            RM_IHPSG13_1P_1024x16_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 10 && DW == 32) begin : g_1024x32
            RM_IHPSG13_1P_1024x32_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 10 && DW == 64) begin : g_1024x64
            RM_IHPSG13_1P_1024x64_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 11 && DW == 32) begin : g_2048x32
            RM_IHPSG13_1P_2048x32_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 11 && DW == 64) begin : g_2048x64
            RM_IHPSG13_1P_2048x64_c2_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 12 && DW == 8) begin : g_4096x8
            RM_IHPSG13_1P_4096x8_c3_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 12 && DW == 16) begin : g_4096x16
            RM_IHPSG13_1P_4096x16_c3_bm_bist i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT),
                .A_BM({DW{1'b1}}),
                .A_BIST_CLK(1'b0),
                .A_BIST_EN(1'b0),
                .A_BIST_MEN(1'b0),
                .A_BIST_WEN(1'b0),
                .A_BIST_REN(1'b0),
                .A_BIST_ADDR({AW{1'b0}}),
                .A_BIST_DIN({DW{1'b0}}),
                .A_BIST_BM({DW{1'b0}})
            );
        end
        if (AW == 13 && DW == 32) begin : g_8192x32
            RM_IHPSG13_1P_8192x32_c4 i_ram (
                .A_CLK(CLK),
                .A_MEN(A_MEN),
                .A_WEN(A_WEN),
                .A_REN(1'b1),
                .A_ADDR(A_ADDR),
                .A_DIN(A_DIN),
                .A_DLY(1'b1),
                .A_DOUT(A_DOUT)
            );
        end
        if (!SUPPORTED) begin : g_unsupported
            sram_1p_ihp_unsupported_size i_unsupported ();
        end
    endgenerate
endmodule
