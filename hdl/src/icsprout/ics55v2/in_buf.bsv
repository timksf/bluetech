package in_buf;

import Vector :: *;
import DefaultValue :: *;

import pdbsdu :: *;

//PDISDU per bit with default config (CMOS input, no pull), use pdisdu directly for pulls or Schmitt input
module in_buf#(Bit#(n) pad)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pdisdu(defaultValue, pad[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
