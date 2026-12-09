// port lists of the sg13g2 cells used by ihp/sg13g2, taken from IHP-Open-PDK sg13g2_stdcell.v
(* blackbox *) module sg13g2_buf_1 (X, A);
    output X;
    input A;
endmodule

(* blackbox *) module sg13g2_inv_1 (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module sg13g2_lgcp_1 (GCLK, CLK, GATE);
    output GCLK;
    input CLK, GATE;
endmodule

(* blackbox *) module sg13g2_dlhq_1 (Q, D, GATE);
    output Q;
    input D, GATE;
endmodule

(* blackbox *) module sg13g2_mux2_1 (X, A0, A1, S);
    output X;
    input A0, A1, S;
endmodule


// sg13g2_io pads and sg13g2_sram macros used by ihp/sg13g2, port lists from IHP-Open-PDK

(* blackbox *) module sg13g2_IOPadIn (iovdd, iovss, vdd, vss, pad, p2c);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    output p2c;
endmodule

(* blackbox *) module sg13g2_IOPadOut4mA (iovdd, iovss, vdd, vss, pad, c2p);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
endmodule

(* blackbox *) module sg13g2_IOPadInOut4mA (iovdd, iovss, vdd, vss, pad, c2p, c2p_en, p2c);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
    input c2p_en;
    output p2c;
endmodule

(* blackbox *) module RM_IHPSG13_1P_256x32_c2_bm_bist (A_CLK, A_MEN, A_WEN, A_REN, A_ADDR, A_DIN, A_DLY, A_DOUT, A_BM, A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN, A_BIST_ADDR, A_BIST_DIN, A_BIST_BM);
    input A_CLK;
    input A_MEN;
    input A_WEN;
    input A_REN;
    input [7:0] A_ADDR;
    input [31:0] A_DIN;
    input A_DLY;
    output [31:0] A_DOUT;
    input [31:0] A_BM;
    input A_BIST_CLK;
    input A_BIST_EN;
    input A_BIST_MEN;
    input A_BIST_WEN;
    input A_BIST_REN;
    input [7:0] A_BIST_ADDR;
    input [31:0] A_BIST_DIN;
    input [31:0] A_BIST_BM;
endmodule

(* blackbox *) module RM_IHPSG13_2P_256x32_c2_bm_bist (A_CLK, A_MEN, A_WEN, A_REN, A_ADDR, A_DIN, A_DLY, A_DOUT, A_BM, A_BIST_CLK, A_BIST_EN, A_BIST_MEN, A_BIST_WEN, A_BIST_REN, A_BIST_ADDR, A_BIST_DIN, A_BIST_BM, B_CLK, B_MEN, B_WEN, B_REN, B_ADDR, B_DIN, B_DLY, B_DOUT, B_BM, B_BIST_CLK, B_BIST_EN, B_BIST_MEN, B_BIST_WEN, B_BIST_REN, B_BIST_ADDR, B_BIST_DIN, B_BIST_BM);
    input A_CLK;
    input A_MEN;
    input A_WEN;
    input A_REN;
    input [7:0] A_ADDR;
    input [31:0] A_DIN;
    input A_DLY;
    output [31:0] A_DOUT;
    input [31:0] A_BM;
    input A_BIST_CLK;
    input A_BIST_EN;
    input A_BIST_MEN;
    input A_BIST_WEN;
    input A_BIST_REN;
    input [7:0] A_BIST_ADDR;
    input [31:0] A_BIST_DIN;
    input [31:0] A_BIST_BM;
    input B_CLK;
    input B_MEN;
    input B_WEN;
    input B_REN;
    input [7:0] B_ADDR;
    input [31:0] B_DIN;
    input B_DLY;
    output [31:0] B_DOUT;
    input [31:0] B_BM;
    input B_BIST_CLK;
    input B_BIST_EN;
    input B_BIST_MEN;
    input B_BIST_WEN;
    input B_BIST_REN;
    input [7:0] B_BIST_ADDR;
    input [31:0] B_BIST_DIN;
    input [31:0] B_BIST_BM;
endmodule

(* blackbox *) module sg13g2_IOPadOut16mA (iovdd, iovss, vdd, vss, pad, c2p);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
endmodule

(* blackbox *) module sg13g2_IOPadOut30mA (iovdd, iovss, vdd, vss, pad, c2p);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
endmodule

(* blackbox *) module sg13g2_IOPadInOut16mA (iovdd, iovss, vdd, vss, pad, c2p, c2p_en, p2c);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
    input c2p_en;
    output p2c;
endmodule

(* blackbox *) module sg13g2_IOPadInOut30mA (iovdd, iovss, vdd, vss, pad, c2p, c2p_en, p2c);
    inout iovdd;
    inout iovss;
    inout vdd;
    inout vss;
    inout pad;
    input c2p;
    input c2p_en;
    output p2c;
endmodule
