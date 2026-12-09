package clk_gate;

import CellIfc :: *;

//latch based integrated clock gate
import "BVI" sg13cmos5l_lgcp_1 =
module lgcp_1_raw#(Bool gate)(ClockOut_ifc);
    default_clock clk_i(CLK);
    default_reset rst();

    port GATE = gate;
    output_clock clk_o(GCLK);
    ancestor(clk_o, clk_i);

    path(CLK, GCLK);
    path(GATE, GCLK);
endmodule

module clk_gate(ClockGate_ifc);
    Reg#(Bool) r_gate <- mkRegA(True);
    let i_gate <- lgcp_1_raw(r_gate);

    method Action set_gate(Bool en);
        r_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
