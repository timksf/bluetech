package clk_gate;

import dcca :: *;
import CellIfc :: *;

module clk_gate(ClockGate_ifc);
    Clock clk_i <- exposeCurrentClock;
    Reg#(Bool) r_gate <- mkRegA(True);
    let gated <- dcca_clock_gate(clk_i, r_gate);

    method Action set_gate(Bool en);
        r_gate <= en;
    endmethod
    interface clk = gated;
endmodule

endpackage
