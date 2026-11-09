package diff_in;

import Vector :: *;

import "BVI" IBUFDS =
module ibufds_raw#(Bit#(1) p, Bit#(1) n)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port I  = p;
    port IB = n;
    method O _read;

    path(I, O);
    path(IB, O);
    schedule _read CF _read;
endmodule

module diff_in#(Bit#(w) p, Bit#(w) n)(ReadOnly#(Bit#(w)));
    Vector#(w, ReadOnly#(Bit#(1))) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
        bufs[idx] <- ibufds_raw(p[idx], n[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, bufs));
endmodule

endpackage
