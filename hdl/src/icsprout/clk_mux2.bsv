package clk_mux2;

import CellIfc :: *;
import ics55_stdcell :: *;

//MUX2X1 (ics55v1) or CLKMX2X1 (ics55v2), not glitch free, kept as a cell so synthesis does not
//restructure the clock path
module clk_mux2#(Clock clk0, Clock clk1)(ClockMux2_ifc);
    Reg#(Bool) r_sel <- mkRegA(False);
    let i_mux <- ics55_clkmux(clk0, clk1, r_sel);

    method Action select(Bool sel1);
        r_sel <= sel1;
    endmethod
    interface clk = i_mux.clk_o;
endmodule

endpackage
