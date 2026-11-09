package ilvds;

import Clocks :: *;

interface ILVDSClock_ifc;
    interface Clock clk_o;
endinterface

import "BVI" ILVDS =
module ilvds_clock_raw#(Clock clk_p, Clock clk_n)(ILVDSClock_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_p(A)  = clk_p;
    input_clock clk_n(AN) = clk_n;
    output_clock clk_o(Z);
    same_family(clk_p, clk_o);

    path(A, Z);
    path(AN, Z);
endmodule

module ilvds_clock#(Clock clk_p, Clock clk_n)(Clock);
    let i_ilvds <- ilvds_clock_raw(clk_p, clk_n);
    return i_ilvds.clk_o;
endmodule

endpackage
