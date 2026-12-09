package clk_gate;

import CellIfc :: *;
import ics55_stdcell :: *;

//latch based integrated clock gate CKGTX1, enabled after reset
module clk_gate(ClockGate_ifc);
    Reg#(Bool) r_gate <- mkRegA(True);
    let i_gate <- ics55_icg(r_gate);

    method Action set_gate(Bool en);
        r_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
