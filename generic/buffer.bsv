package buffer;

//buffer that synthesis must keep, the generic version is a plain wire
//named buffer because buf is a reserved Verilog keyword in bsc
module buffer#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    method _read = d;
endmodule

endpackage
