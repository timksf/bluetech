package out_buf;

import Vector :: *;
import DefaultValue :: *;

import pdbsdu :: *;

//PDBSDU per bit with default config (drive code 4), use pdbsdu_out directly for other settings
module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pdbsdu_out(defaultValue, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
