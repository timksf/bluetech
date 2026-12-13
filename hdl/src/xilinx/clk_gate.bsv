package clk_gate;

import CellIfc :: *;
import ClockWires :: *;

//attribute free BUFGCE so it works for 7-series and UltraScale
import "BVI" BUFGCE =
module bufgce_gate_raw#(Bool ce)(ClockOut_ifc);
    default_clock clk_i(I, (*unused*) clk_gate);
    default_reset rst();

    port CE = ce;
    output_clock clk_o(O);
    ancestor(clk_o, clk_i);

    path(I, O);
    path(CE, O);
endmodule

//enabled after reset, the registered enable is the gate of the output clock
module clk_gate(ClockGate_ifc);
    Reg#(Bool)   rg_gate  <- mkRegA(True);
    ClockOut_ifc i_bufgce <- bufgce_gate_raw(rg_gate);
    ClockOut_ifc i_gate   <- clock_add_gate(i_bufgce.clk_o, rg_gate);

    method Action set_gate(Bool en);
        rg_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
