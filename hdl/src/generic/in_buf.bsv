package in_buf;

//input pad, the generic version is a plain wire
module in_buf#(Bit#(n) pad)(ReadOnly#(Bit#(n)));
    method _read = pad;
endmodule

endpackage
