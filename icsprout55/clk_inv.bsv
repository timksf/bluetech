package clk_inv;

import CellIfc :: *;

import "BVI" INVX1H7R =
module invx1_raw#(Clock clk_i)(ClockOut_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(A, (*unused*) clk_i_gate) = clk_i;
    output_clock clk_o(Y);

    path(A, Y);
endmodule

module clk_inv#(Clock clk_i)(Clock);
    let i_inv <- invx1_raw(clk_i);
    return i_inv.clk_o;
endmodule

endpackage
