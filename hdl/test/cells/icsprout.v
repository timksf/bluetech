// port lists of the ics55_ecos_sram macros used by icsprout sram_1p (word write, no power
// pins), taken from the compiler's <macro>_stub.v; the macros are the same for ics55v1 and ics55v2
(* blackbox *) module ics55_ecos_sram_64x16_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [5:0] A;
    input CEB;
    input CLK;
    input [15:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [15:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_64x64_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [5:0] A;
    input CEB;
    input CLK;
    input [63:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [63:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_128x32_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [6:0] A;
    input CEB;
    input CLK;
    input [31:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [31:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_256x8_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [7:0] A;
    input CEB;
    input CLK;
    input [7:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [7:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_256x16_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [7:0] A;
    input CEB;
    input CLK;
    input [15:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [15:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_256x32_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [7:0] A;
    input CEB;
    input CLK;
    input [31:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [31:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_256x48_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [7:0] A;
    input CEB;
    input CLK;
    input [47:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [47:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_256x64_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [7:0] A;
    input CEB;
    input CLK;
    input [63:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [63:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_512x8_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [8:0] A;
    input CEB;
    input CLK;
    input [7:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [7:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_512x16_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [8:0] A;
    input CEB;
    input CLK;
    input [15:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [15:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_512x32_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [8:0] A;
    input CEB;
    input CLK;
    input [31:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [31:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_512x64_m4_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [8:0] A;
    input CEB;
    input CLK;
    input [63:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [63:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_1024x8_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [9:0] A;
    input CEB;
    input CLK;
    input [7:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [7:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_1024x16_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [9:0] A;
    input CEB;
    input CLK;
    input [15:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [15:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_1024x32_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [9:0] A;
    input CEB;
    input CLK;
    input [31:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [31:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_1024x64_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [9:0] A;
    input CEB;
    input CLK;
    input [63:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [63:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_2048x32_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [10:0] A;
    input CEB;
    input CLK;
    input [31:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [31:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_2048x64_m8_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [10:0] A;
    input CEB;
    input CLK;
    input [63:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [63:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_4096x8_m32_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [11:0] A;
    input CEB;
    input CLK;
    input [7:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [7:0] Q;
endmodule

(* blackbox *) module ics55_ecos_sram_4096x16_m16_ww (MAR, D, Q, MARE, GWEB, A, CLK, CEB);
    input [11:0] A;
    input CEB;
    input CLK;
    input [15:0] D;
    input GWEB;
    input [3:0] MAR;
    input MARE;
    output [15:0] Q;
endmodule
