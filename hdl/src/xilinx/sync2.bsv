package sync2;

import Clocks :: *;
import CellIfc :: *;

//xilinx/rtl/sync2_async_reg.v, same behaviour as the generic SyncBit version plus ASYNC_REG
import "BVI" sync2_async_reg =
module sync2_async_reg_raw#(Clock s_clk, Reset s_rst, Clock d_clk)(Sync2_ifc#(n));
    parameter WIDTH = valueOf(n);

    default_clock no_clock;
    default_reset no_reset;

    input_clock s_clk(S_CLK, (*unused*) s_gate) = s_clk;
    input_reset s_rst(S_RST) clocked_by(s_clk)  = s_rst;
    input_clock d_clk(D_CLK, (*unused*) d_gate) = d_clk;

    method send(S_D) enable(S_EN) clocked_by(s_clk) reset_by(s_rst);
    method D_Q read clocked_by(d_clk) reset_by(no_reset);

    schedule send C send;
    schedule read CF read;
endmodule

//send in the current clock, read in d_clk
module sync2_from_cc#(Clock d_clk)(Sync2_ifc#(n));
    Clock clk <- exposeCurrentClock;
    Reset rst <- exposeCurrentReset;
    let i_sync <- sync2_async_reg_raw(clk, rst, d_clk);
    return i_sync;
endmodule

//send in s_clk, read in the current clock
module sync2_to_cc#(Clock s_clk, Reset s_rst)(Sync2_ifc#(n));
    Clock clk <- exposeCurrentClock;
    let i_sync <- sync2_async_reg_raw(s_clk, s_rst, clk);
    return i_sync;
endmodule

endpackage
