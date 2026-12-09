package bufgce_div;

import Clocks :: *;

interface BUFGCE_DIVClock_ifc;
    interface Clock clk_o;
endinterface

import "BVI" BUFGCE_DIV =
module bufgce_div_clock_raw#(Integer divide, Clock clk_i)(BUFGCE_DIVClock_ifc);
    parameter BUFGCE_DIVIDE = divide;
    parameter SIM_DEVICE    = "ULTRASCALE_PLUS";

    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(I, (*unused*) clk_i_gate) = clk_i;
    port CE  = Bit#(1)'(1);
    port CLR = Bit#(1)'(0);
    output_clock clk_o(O);
endmodule

//global clock buffer dividing by 1 to 8, always enabled
module bufgce_div_clock#(Integer divide, Clock clk_i)(Clock);
    let i_bufg <- bufgce_div_clock_raw(divide, clk_i);
    return i_bufg.clk_o;
endmodule

endpackage
