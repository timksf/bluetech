package clk_buf;

//global or tree clock buffer, generic and ASIC flows leave buffering to clock tree synthesis
module clk_buf#(Clock clk_i)(Clock);
    return clk_i;
endmodule

endpackage
