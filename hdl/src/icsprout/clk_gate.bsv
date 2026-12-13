package clk_gate;

import CellIfc :: *;
import ClockWires :: *;
import ics55_stdcell :: *;

//latch based integrated clock gate CKGTX1, enabled after reset, the registered enable is the gate of the output clock
module clk_gate(ClockGate_ifc);
    Reg#(Bool)   rg_gate <- mkRegA(True);
    ClockOut_ifc i_cell  <- ics55_icg(rg_gate);
    ClockOut_ifc i_gate  <- clock_add_gate(i_cell.clk_o, rg_gate);

    method Action set_gate(Bool en);
        rg_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
