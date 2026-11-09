package rst_sync;

import CellIfc :: *;

//xilinx/rtl/rst_sync_async_reg.v, same behaviour as the generic version plus ASYNC_REG
import "BVI" rst_sync_async_reg =
module rst_sync_async_reg_raw#(Reset rst_in)(ResetOut_ifc);
    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset no_reset;

    input_reset rst_in(IN_RST) clocked_by(no_clock) = rst_in;
    output_reset rst_o(OUT_RST) clocked_by(clk);
endmodule

module rst_sync#(Reset rst_in)(Reset);
    let i_sync <- rst_sync_async_reg_raw(rst_in);
    return i_sync.rst_o;
endmodule

endpackage
