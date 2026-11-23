package in_buf;

import Vector :: *;

import ibuf :: *;

module in_buf#(Bit#(n) pad)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) i_pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        i_pads[idx] <- ibuf(pad[idx]);

    function Bit#(1) read_pad(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(read_pad, i_pads));
endmodule

endpackage
