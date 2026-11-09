package out_buf;

import Vector :: *;
import DefaultValue :: *;
import pbmux :: *;

//P65_1233_PBMUX per bit with default config (8 mA), use pbmux_out directly for other settings
module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pbmux_out(defaultValue, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
