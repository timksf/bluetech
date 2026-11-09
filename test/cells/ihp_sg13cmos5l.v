// port lists of the sg13cmos5l cells used by ihp_sg13cmos5l, taken from IHP-Open-PDK sg13cmos5l_stdcell.v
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

(* blackbox *) module sg13cmos5l_mux2_1 (X, A0, A1, S);
    output X;
    input A0, A1, S;
endmodule
