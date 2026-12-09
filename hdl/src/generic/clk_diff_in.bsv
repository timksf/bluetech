package clk_diff_in;

//differential clock input, the generic version just uses the positive leg
module clk_diff_in#(Clock clk_p, Clock clk_n)(Clock);
    return clk_p;
endmodule

endpackage
