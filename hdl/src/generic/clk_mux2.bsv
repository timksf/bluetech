package clk_mux2;

import Clocks :: *;
import CellIfc :: *;

//combinational mux, not glitch free, select is registered in the current clock
module clk_mux2#(Clock clk0, Clock clk1)(ClockMux2_ifc);
    let i_mux <- mkClockMux(clk1, clk0);

    method select = i_mux.select;
    interface clk = i_mux.clock_out;
endmodule

endpackage
