package flop;

import Vector :: *;

import ics55_stdcell :: *;

/*
 * Flop with asynchronous reset to reset_val, one DFFR (reset 0) or DFFS (reset 1) cell per bit.
 * reset_val must be a constant. A cycle without write keeps the value through a mux in front of D.
 */
module flop#(t reset_val)(Reg#(t)) provisos(Bits#(t, w));
    Vector#(w, Ics55Dff_ifc) dffs = newVector;
    for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
        if(pack(reset_val)[idx] == 1) dffs[idx] <- ics55_dffs;
        else                          dffs[idx] <- ics55_dffr;

    RWire#(t) w_write <- mkRWire;

    function Bit#(1) get_q(Ics55Dff_ifc f) = f.q;
    Bit#(w) q = pack(map(get_q, dffs));

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_drive;
        Bit#(w) d = pack(fromMaybe(unpack(q), w_write.wget));
        for(Integer idx = 0; idx < valueOf(w); idx = idx + 1)
            dffs[idx].d(d[idx]);
    endrule

    method Action _write(t v);
        w_write.wset(v);
    endmethod
    method _read = unpack(q);
endmodule

endpackage
