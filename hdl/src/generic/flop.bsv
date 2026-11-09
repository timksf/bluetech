package flop;

//flop with asynchronous reset to reset_val
module flop#(t reset_val)(Reg#(t)) provisos(Bits#(t, w));
    (* hide *)
    Reg#(t) _r <- mkRegA(reset_val);
    return _r;
endmodule

endpackage
