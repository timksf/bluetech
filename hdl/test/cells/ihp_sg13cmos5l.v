// port lists of the sg13cmos5l cells used by ihp/sg13cmos5l, taken from IHP-Open-PDK dev f658ac2
// (2026-11-06), ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell.v
(* blackbox *) module sg13cmos5l_buf_1 (X, A);
    output X;
    input A;
endmodule

(* blackbox *) module sg13cmos5l_inv_1 (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module sg13cmos5l_lgcp_1 (GCLK, CLK, GATE);
    output GCLK;
    input CLK, GATE;
endmodule

(* blackbox *) module sg13cmos5l_dlhq_1 (Q, D, GATE);
    output Q;
    input D, GATE;
endmodule

(* blackbox *) module sg13cmos5l_mux2_1 (X, A0, A1, S);
    output X;
    input A0, A1, S;
endmodule

// sg13cmos5l_io pads (IHP-Open-PDK dev f658ac2) and the sg13g2_sram macros, which sg13cmos5l_sram
// links to
(* blackbox *) module sg13cmos5l_IOPadIn (pad, p2c, vdd, vss, iovdd, iovss);
    input pad;
    output p2c;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule

(* blackbox *) module sg13cmos5l_IOPadOut4mA (pad, c2p, vdd, vss, iovdd, iovss);
    output pad;
    input c2p;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule

(* blackbox *) module sg13cmos5l_IOPadInOut4mA (pad, c2p, p2c, c2p_en, vdd, vss, iovdd, iovss);
    inout pad;
    input c2p;
    output p2c;
    input c2p_en;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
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

(* blackbox *) module sg13cmos5l_IOPadOut16mA (pad, c2p, vdd, vss, iovdd, iovss);
    output pad;
    input c2p;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule

(* blackbox *) module sg13cmos5l_IOPadOut30mA (pad, c2p, vdd, vss, iovdd, iovss);
    output pad;
    input c2p;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule

(* blackbox *) module sg13cmos5l_IOPadInOut16mA (pad, c2p, p2c, c2p_en, vdd, vss, iovdd, iovss);
    inout pad;
    input c2p;
    output p2c;
    input c2p_en;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule

(* blackbox *) module sg13cmos5l_IOPadInOut30mA (pad, c2p, p2c, c2p_en, vdd, vss, iovdd, iovss);
    inout pad;
    input c2p;
    output p2c;
    input c2p_en;
    inout vdd;
    inout vss;
    inout iovdd;
    inout iovss;
endmodule
