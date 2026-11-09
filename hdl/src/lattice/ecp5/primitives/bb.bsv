package bb;

import Clocks :: *;
import Vector :: *;

(* always_enabled *)
interface BBRaw_ifc;
    method Bit#(1) o();
    method Action  t(Bit#(1) b);
    method Action  i(Bit#(1) b);

    interface Inout#(Bit#(1)) io;
endinterface

(* always_enabled *)
interface BB_ifc;
    method Action  o(Bit#(1) b);
    method Action  oe(Bit#(1) b);
    method Bit#(1) i();

    interface Inout#(Bit#(1)) io;
endinterface

(* always_enabled *)
interface BBs_ifc#(numeric type n);
    method Action  o(Bit#(n) b);
    method Action  oe(Bit#(n) b);
    method Bit#(n) i();

    interface Vector#(n, Inout#(Bit#(1))) io;
endinterface

import "BVI" BB =
module bb_raw(BBRaw_ifc);
    //the clock only gives the methods a domain, it is not connected
    default_clock clk();
    default_reset no_reset;

    method i(I) enable((*inhigh*) EN_i);
    method t(T) enable((*inhigh*) EN_t);
    method O o();
    ifc_inout io(B) clocked_by(no_clock) reset_by(no_reset);

    path(I, O);
    path(T, O);
    schedule (o, t, i) CF (o, t, i);
endmodule

module bb(BB_ifc);
    let i_bb <- bb_raw;

    //terminology is flipped to have I for input and O for output, oe is active high
    method o = i_bb.i;
    method i = i_bb.o;
    method Action oe(Bit#(1) b);
        i_bb.t(~b);
    endmethod
    interface io = i_bb.io;
endmodule

module bbs(BBs_ifc#(n));
    Vector#(n, BB_ifc) i_bbs <- replicateM(bb);

    function Inout#(Bit#(1)) get_io(BB_ifc i_bb) = i_bb.io;

    method Action o(Bit#(n) bs);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            i_bbs[idx].o(bs[idx]);
    endmethod
    method Action oe(Bit#(n) bs);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            i_bbs[idx].oe(bs[idx]);
    endmethod
    method Bit#(n) i();
        Bit#(n) r = 0;
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            r[idx] = i_bbs[idx].i();
        return r;
    endmethod
    interface io = map(get_io, i_bbs);
endmodule

endpackage
