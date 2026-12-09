package sync2;

import Clocks :: *;
import Vector :: *;

import CellIfc :: *;
import flop :: *;
import ics55_stdcell :: *;

/*
 * Two flop synchronizer from flop cells, same behaviour as the generic SyncBit version: a source
 * flop written by send, then two flops in the destination clock, all reset by the source reset.
 * The cells are instantiated directly, so synthesis keeps them; the destination flop instance
 * names end in i_meta_<bit> and i_sync_<bit> for CDC constraints.
 */
module sync2_cells#(Clock s_clk, Reset s_rst, Clock d_clk)(Sync2_ifc#(n));
    Reg#(Bit#(n))            i_src   <- flop(0, clocked_by s_clk, reset_by s_rst);
    ReadOnly#(Bit#(n))       i_cross <- mkNullCrossingWire(d_clk, i_src, clocked_by s_clk, reset_by s_rst);
    Vector#(n, Ics55Dff_ifc) i_meta  <- replicateM(ics55_dffr(clocked_by d_clk, reset_by s_rst));
    Vector#(n, Ics55Dff_ifc) i_sync  <- replicateM(ics55_dffr(clocked_by d_clk, reset_by s_rst));

    function Bit#(1) get_q(Ics55Dff_ifc f) = f.q;

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_shift;
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1) begin
            i_meta[idx].d(i_cross[idx]);
            i_sync[idx].d(i_meta[idx].q);
        end
    endrule

    method Action send(Bit#(n) d);
        i_src <= d;
    endmethod
    method read = pack(map(get_q, i_sync));
endmodule

//send in the current clock, read in d_clk
module sync2_from_cc#(Clock d_clk)(Sync2_ifc#(n));
    Clock clk <- exposeCurrentClock;
    Reset rst <- exposeCurrentReset;
    let i_sync <- sync2_cells(clk, rst, d_clk);
    return i_sync;
endmodule

//send in s_clk, read in the current clock
module sync2_to_cc#(Clock s_clk, Reset s_rst)(Sync2_ifc#(n));
    Clock clk <- exposeCurrentClock;
    let i_sync <- sync2_cells(s_clk, s_rst, clk);
    return i_sync;
endmodule

endpackage
