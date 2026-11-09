// port lists of the ics55_LLSC_H7CR cells used by icsprout55, taken from the icsprout55-pdk Verilog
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
