package clk_gate;

import CellIfc :: *;

//latch based integrated clock gate, ECK = CK & latched E
import "BVI" ICGX1H7R =
module icgx1_raw#(Bool gate)(ClockOut_ifc);
    default_clock clk_i(CK);
    default_reset rst();

    port E = gate;
    output_clock clk_o(ECK);
    ancestor(clk_o, clk_i);

    path(CK, ECK);
    path(E, ECK);
endmodule

module clk_gate(ClockGate_ifc);
    Reg#(Bool) r_gate <- mkRegA(True);
    let i_gate <- icgx1_raw(r_gate);

    method Action set_gate(Bool en);
        r_gate <= en;
    endmethod
    interface clk = i_gate.clk_o;
endmodule

endpackage
