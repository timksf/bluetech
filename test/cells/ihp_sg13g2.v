// port lists of the sg13g2 cells used by ihp_sg13g2, taken from IHP-Open-PDK sg13g2_stdcell.v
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

(* blackbox *) module sg13g2_mux2_1 (X, A0, A1, S);
    output X;
    input A0, A1, S;
endmodule
