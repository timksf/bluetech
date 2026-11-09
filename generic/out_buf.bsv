package out_buf;

//output pad, the generic version is a plain wire
module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    method _read = d;
endmodule

endpackage
