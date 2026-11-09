package clk_mux2;

import CellIfc :: *;

//glitch free global clock mux, S=0 selects I0
import "BVI" BUFGMUX =
module bufgmux_raw#(Clock clk0, Clock clk1, Bool sel1)(ClockOut_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    input_clock clk0(I0, (*unused*) clk0_gate) = clk0;
    input_clock clk1(I1, (*unused*) clk1_gate) = clk1;
    port S = sel1;
    output_clock clk_o(O);

    path(I0, O);
    path(I1, O);
    path(S, O);
endmodule

module clk_mux2#(Clock clk0, Clock clk1)(ClockMux2_ifc);
    Reg#(Bool) r_sel <- mkRegA(False);
    let i_mux <- bufgmux_raw(clk0, clk1, r_sel);

    method Action select(Bool sel1);
        r_sel <= sel1;
    endmethod
    interface clk = i_mux.clk_o;
endmodule

endpackage
