// port lists of the ics55_LLSC_H7CR (RVT) cells and ICsprout_55LLULP1233_IO pads used by icsprout/ics55v1,
// extracted from icsprout55-pdk branch ics55-v1 (v1.10.103): IP/STD_cell/ics55_LLSC_H7C_V1p10C100/ics55_LLSC_H7CR/verilog
// and IP/IO/ICsprout_55LLULP1233_IO_251013/verilog/icsIOA_N55_3P3.v; supply pins of the pads are inout

(* blackbox *) module BUFX1H7R (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module INVX1H7R (Y, A);
    output Y;
    input A;
endmodule

(* blackbox *) module ICGX1H7R (CK, E, ECK);
    input CK;
    input E;
    output ECK;
endmodule

(* blackbox *) module MUX2X1H7R (Y, A, B, S0);
    output Y;
    input A;
    input B;
    input S0;
endmodule

(* blackbox *) module DFFRQX1H7R (D, RN, CK, Q);
    input D;
    input RN;
    input CK;
    output Q;
endmodule

(* blackbox *) module DFFSQX1H7R (Q, CK, D, SN);
    output Q;
    input CK;
    input D;
    input SN;
endmodule

(* blackbox *) module DFFQX1H7R (Q, CK, D);
    output Q;
    input CK;
    input D;
endmodule

(* blackbox *) module DFFNQX1H7R (Q, CKN, D);
    output Q;
    input CKN;
    input D;
endmodule

(* blackbox *) module P65_1233_PBMUX (C, A, PAD, IE, CS, I, OE, OD, PU, PD, DS0, DS1, VDD, VDDIO, VSS, VSSIO);
    output C;
    inout A;
    inout PAD;
    input IE;
    input CS;
    input I;
    input OE;
    input OD;
    input PU;
    input PD;
    input DS0;
    input DS1;
    inout VDD;
    inout VDDIO;
    inout VSS;
    inout VSSIO;
endmodule

(* blackbox *) module P65_1233_PWE (E, XIN, XOUT, XC, VDD, VDDIO, VSS, VSSIO);
    input E;
    input XIN;
    output XOUT;
    output XC;
    inout VDD;
    inout VDDIO;
    inout VSS;
    inout VSSIO;
endmodule

(* blackbox *) module P65_1233_PAR (A, PAD, VDDA, VSSA, VDD, VSS);
    inout A;
    inout PAD;
    inout VDDA;
    inout VSSA;
    inout VDD;
    inout VSS;
endmodule

(* blackbox *) module P65_1233_PAR_5 (A, PAD, VDDA, VSSA, VDD, VSS);
    inout A;
    inout PAD;
    inout VDDA;
    inout VSSA;
    inout VDD;
    inout VSS;
endmodule
