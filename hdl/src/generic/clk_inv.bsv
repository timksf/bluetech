package clk_inv;

import Clocks :: *;

module clk_inv#(Clock clk_i)(Clock);
    let i_inv <- mkClockInverter(clocked_by clk_i, reset_by noReset);
    return i_inv.slowClock;
endmodule

endpackage
