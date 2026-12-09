package bufr;

import Clocks :: *;

//7-series regional clock buffer with divider, phase aligned to a BUFIO on the same source, so it can clock CLKDIV
interface BUFRClock_ifc;
    interface Clock clk_o;
endinterface

import "BVI" BUFR =
module bufr_clock_raw#(String divide, Clock clk_i)(BUFRClock_ifc);
    parameter BUFR_DIVIDE = divide;
    parameter SIM_DEVICE  = "7SERIES";

    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(I) = clk_i;
    output_clock clk_o(O);

    port CE  clocked_by(no_clock) reset_by(no_reset) = Bit#(1)'(1);
    port CLR clocked_by(no_clock) reset_by(no_reset) = Bit#(1)'(0);

    path(I, O);
endmodule

//divide is "BYPASS" or "1" to "8"
module bufr_clock#(String divide, Clock clk_i)(Clock);
    let i_bufr <- bufr_clock_raw(divide, clk_i);
    return i_bufr.clk_o;
endmodule

endpackage
