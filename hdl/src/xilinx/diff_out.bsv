package diff_out;

import Vector :: *;
import DefaultValue :: *;
import CellIfc :: *;
import obufds :: *;

//OBUFDS per bit with default config, use obufds directly for IOSTANDARD or SLEW
module diff_out#(Bit#(w) d)(DiffOut_ifc#(w));
    Vector#(w, OBUFDS_ifc) bufs = newVector;
    for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
        bufs[idx] <- obufds(defaultValue, d[idx]);

    function Bit#(1) get_p(OBUFDS_ifc b) = b.o;
    function Bit#(1) get_n(OBUFDS_ifc b) = b.ob;
    method p = pack(map(get_p, bufs));
    method n = pack(map(get_n, bufs));
endmodule

endpackage
