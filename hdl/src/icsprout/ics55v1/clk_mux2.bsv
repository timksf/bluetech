package clk_mux2;

import CellIfc :: *;

//plain mux cell, not glitch free, S0=1 selects B
import "BVI" MUX2X1H7R =
module mux2x1_raw#(Clock clk0, Clock clk1, Bool sel1)(ClockOut_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    input_clock clk0(A, (*unused*) clk0_gate) = clk0;
    input_clock clk1(B, (*unused*) clk1_gate) = clk1;
    port S0 = sel1;
    output_clock clk_o(Y);

    path(A, Y);
    path(B, Y);
    path(S0, Y);
endmodule

module clk_mux2#(Clock clk0, Clock clk1)(ClockMux2_ifc);
    Reg#(Bool) r_sel <- mkRegA(False);
    let i_mux <- mux2x1_raw(clk0, clk1, r_sel);

    method Action select(Bool sel1);
        r_sel <= sel1;
    endmethod
    interface clk = i_mux.clk_o;
endmodule

endpackage
