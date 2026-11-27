// port lists of the ICsprout55_SC9T_BASIC_SVT cells and IC055L_GPIO3P3V_CDG pads used by icsprout/ics55v2,
// extracted from icsprout55-pdk main (v2-2026.10.28): IP/STD_cell/ICsprout55_SC9T_BASIC_SVT/verilog/ICsprout55_9TSVT_basic.v
// and IP/IO/verilog/IC055L_GPIO3P3V_CDG.v; the pad supply pins are not in the Verilog

(* blackbox *) module BUFX1_9TSVT (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module CLKBUFX2_9TSVT (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module CLKINVX1_9TSVT (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module CKGTX1_9TSVT (Q, CK, E, TE);
    output Q;
    input CK;
    input E;
    input TE;
endmodule

(* blackbox *) module CLKMX2X1_9TSVT (Y, A, B, S);
    output Y;
    input A;
    input B;
    input S;
endmodule

(* blackbox *) module DFFRNQX1_9TSVT (Q, CK, D, RN);
    output Q;
    input CK;
    input D;
    input RN;
endmodule

(* blackbox *) module DFFSNQX1_9TSVT (Q, CK, D, SN);
    output Q;
    input CK;
    input D;
    input SN;
endmodule

(* blackbox *) module DFFQX1_9TSVT (Q, CK, D);
    output Q;
    input CK;
    input D;
endmodule

(* blackbox *) module DFFNQX1_9TSVT (Q, CKN, D);
    output Q;
    input CKN;
    input D;
endmodule

(* blackbox *) module PDBSDU (PAD, OE, PU, PD, A, S0, S1, S2, C, IE, ST);
    inout PAD;
    input OE;
    input PU;
    input PD;
    input A;
    input S0;
    input S1;
    input S2;
    output C;
    input IE;
    input ST;
endmodule

(* blackbox *) module PDISDU (PAD, PU, PD, C, IE, ST);
    input PAD;
    input PU;
    input PD;
    output C;
    input IE;
    input ST;
endmodule

(* blackbox *) module POSCX (XIN, XOUT, XC, E);
    input XIN;
    output XOUT;
    output XC;
    input E;
endmodule

(* blackbox *) module POSCXFR (XIN, XOUT, XC, E);
    input XIN;
    output XOUT;
    output XC;
    input E;
endmodule

(* blackbox *) module PANA2 (PAD);
    inout PAD;
endmodule

(* blackbox *) module PANA2I (PAD);
    inout PAD;
endmodule

(* blackbox *) module PANA2C (PAD);
    inout PAD;
endmodule
