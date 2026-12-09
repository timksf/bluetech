package bufio;

import Clocks :: *;

//7-series I/O clock buffer, drives the ISERDESE2/OSERDESE2 CLK pins of its bank from a clock-capable input
interface BUFIOClock_ifc;
    interface Clock clk_o;
endinterface

import "BVI" BUFIO =
module bufio_clock_raw#(Clock clk_i)(BUFIOClock_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(I) = clk_i;
    output_clock clk_o(O);
    ancestor(clk_o, clk_i);
    path(I, O);
endmodule

module bufio_clock#(Clock clk_i)(Clock);
    let i_bufio <- bufio_clock_raw(clk_i);
    return i_bufio.clk_o;
endmodule

endpackage
