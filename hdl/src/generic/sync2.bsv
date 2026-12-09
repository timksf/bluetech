package sync2;

import Clocks :: *;
import Vector :: *;
import CellIfc :: *;

function Bit#(1) sync_read(SyncBitIfc#(Bit#(1)) s) = s.read;

//send in the current clock, read in d_clk
module sync2_from_cc#(Clock d_clk)(Sync2_ifc#(n));
    Vector#(n, SyncBitIfc#(Bit#(1))) syncs <- replicateM(mkSyncBitFromCC(d_clk));

    method Action send(Bit#(n) d);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            syncs[idx].send(d[idx]);
    endmethod
    method read = pack(map(sync_read, syncs));
endmodule

//send in s_clk, read in the current clock
module sync2_to_cc#(Clock s_clk, Reset s_rst)(Sync2_ifc#(n));
    Vector#(n, SyncBitIfc#(Bit#(1))) syncs <- replicateM(mkSyncBitToCC(s_clk, s_rst));

    method Action send(Bit#(n) d);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            syncs[idx].send(d[idx]);
    endmethod
    method read = pack(map(sync_read, syncs));
endmodule

endpackage
