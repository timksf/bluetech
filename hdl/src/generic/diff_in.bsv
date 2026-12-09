package diff_in;

//differential data input, the generic version uses the positive leg
module diff_in#(Bit#(n) p, Bit#(n) n)(ReadOnly#(Bit#(n)));
    method _read = p;
endmodule

endpackage
