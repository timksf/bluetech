package diff_out;

import Vector :: *;
import CellIfc :: *;

import "BVI" OLVDS =
module olvds_raw#(Bit#(1) d)(DiffOut_ifc#(1));
    default_clock clk();
    default_reset rst();

    port A = d;
    method Z  p clocked_by(no_clock) reset_by(no_reset);
    method ZN n clocked_by(no_clock) reset_by(no_reset);

    path(A, Z);
    path(A, ZN);
    schedule (p, n) CF (p, n);
endmodule

module diff_out#(Bit#(w) d)(DiffOut_ifc#(w));
    Vector#(w, DiffOut_ifc#(1)) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
        bufs[idx] <- olvds_raw(d[idx]);

    function Bit#(1) get_p(DiffOut_ifc#(1) b) = b.p;
    function Bit#(1) get_n(DiffOut_ifc#(1) b) = b.n;
    method p = pack(map(get_p, bufs));
    method n = pack(map(get_n, bufs));
endmodule

endpackage
