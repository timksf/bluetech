package buffer;

import Vector :: *;

import "BVI" sg13cmos5l_buf_1 =
module buf_1_raw#(Bit#(1) a)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port A = a;
    method X _read;

    path(A, X);
    schedule _read CF _read;
endmodule

module buffer#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        bufs[idx] <- buf_1_raw(d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, bufs));
endmodule

endpackage
