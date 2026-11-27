// port lists of the ics55_LLSC_H7CR cells used by icsprout/ics55v1, taken from the icsprout55-pdk Verilog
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
    input A, B, S0;
endmodule

// ICsprout_55LLULP1233_IO_251013 bidirectional pad, port list from icsprout55-pdk main e0b1122
// (2026-10-30), IP/IO/ICsprout_55LLULP1233_IO_251013/verilog/icsIOA_N55_3P3.v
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
    inout VDD, VDDIO, VSS, VSSIO;
endmodule
