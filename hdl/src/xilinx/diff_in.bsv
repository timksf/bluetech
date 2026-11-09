package diff_in;

import Vector :: *;
import DefaultValue :: *;
import ibufds :: *;

//IBUFDS per bit with default config, use ibufds directly for DIFF_TERM or IOSTANDARD
module diff_in#(Bit#(w) p, Bit#(w) n)(ReadOnly#(Bit#(w)));
    Vector#(w, ReadOnly#(Bit#(1))) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
        bufs[idx] <- ibufds(defaultValue, p[idx], n[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, bufs));
endmodule

endpackage
