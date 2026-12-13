package clk_gate;

import CellIfc :: *;
import ClockWires :: *;
import dcca :: *;

//DCCA, enabled after reset, the registered enable is the gate of the output clock
module clk_gate(ClockGate_ifc);
    Clock        clk_i    <- exposeCurrentClock;
    Reg#(Bool)   rg_gate  <- mkRegA(True);
    Clock        clk_dcca <- dcca_clock_gate(clk_i, rg_gate);
    ClockOut_ifc i_gate   <- clock_add_gate(clk_dcca, rg_gate);

    method Action set_gate(Bool en);
        rg_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
