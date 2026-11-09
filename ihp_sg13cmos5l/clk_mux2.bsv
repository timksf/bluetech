package clk_mux2;

import CellIfc :: *;

//plain mux cell, not glitch free, kept as a cell so synthesis does not restructure the clock path
import "BVI" sg13cmos5l_mux2_1 =
module mux2_1_raw#(Clock clk0, Clock clk1, Bool sel1)(ClockOut_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    input_clock clk0(A0, (*unused*) clk0_gate) = clk0;
    input_clock clk1(A1, (*unused*) clk1_gate) = clk1;
    port S = sel1;
    output_clock clk_o(X);

    path(A0, X);
    path(A1, X);
    path(S, X);
endmodule

module clk_mux2#(Clock clk0, Clock clk1)(ClockMux2_ifc);
    Reg#(Bool) r_sel <- mkRegA(False);
    let i_mux <- mux2_1_raw(clk0, clk1, r_sel);

    method Action select(Bool sel1);
        r_sel <= sel1;
    endmethod
    interface clk = i_mux.clk_o;
endmodule

endpackage
