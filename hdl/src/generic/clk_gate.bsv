package clk_gate;

import Clocks :: *;
import CellIfc :: *;

//gates the current clock, enabled after reset
module clk_gate(ClockGate_ifc);
    let i_gate <- mkGatedClockFromCC(True);

    method set_gate = i_gate.setGateCond;
    interface clk   = i_gate.new_clk;
endmodule

endpackage
