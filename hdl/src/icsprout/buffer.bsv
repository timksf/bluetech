package buffer;

import Vector :: *;

import ics55_stdcell :: *;

//BUFX1 of the family per bit
module buffer#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        bufs[idx] <- ics55_buf(d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, bufs));
endmodule

endpackage
