package clk_gate;

import CellIfc :: *;

//attribute free BUFGCE so it works for 7-series and UltraScale
import "BVI" BUFGCE =
module bufgce_gate_raw#(Bool ce)(ClockOut_ifc);
    default_clock clk_i(I);
    default_reset rst();

    port CE = ce;
    output_clock clk_o(O);
    ancestor(clk_o, clk_i);

    path(I, O);
    path(CE, O);
endmodule

module clk_gate(ClockGate_ifc);
    Reg#(Bool) r_gate <- mkRegA(True);
    let i_bufgce <- bufgce_gate_raw(r_gate);

    method Action set_gate(Bool en);
        r_gate <= en;
    endmethod
    interface clk = i_bufgce.clk_o;
endmodule

endpackage
