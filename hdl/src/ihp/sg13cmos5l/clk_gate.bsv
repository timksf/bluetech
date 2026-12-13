package clk_gate;

import CellIfc :: *;
import ClockWires :: *;

//latch based integrated clock gate
import "BVI" sg13cmos5l_lgcp_1 =
module lgcp_1_raw#(Bool gate)(ClockOut_ifc);
    default_clock clk_i(CLK, (*unused*) clk_gate);
    default_reset rst();

    port GATE = gate;
    output_clock clk_o(GCLK);
    ancestor(clk_o, clk_i);

    path(CLK, GCLK);
    path(GATE, GCLK);
endmodule

//enabled after reset, the registered enable is the gate of the output clock
module clk_gate(ClockGate_ifc);
    Reg#(Bool)   rg_gate <- mkRegA(True);
    ClockOut_ifc i_cell  <- lgcp_1_raw(rg_gate);
    ClockOut_ifc i_gate  <- clock_add_gate(i_cell.clk_o, rg_gate);

    method Action set_gate(Bool en);
        rg_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
