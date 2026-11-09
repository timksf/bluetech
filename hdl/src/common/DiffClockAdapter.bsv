package DiffClockAdapter;

import Clocks :: *;

import clk_diff_in :: *;
import clk_buf :: *;

interface DiffClockAdapter_ifc#(type device_ifc);
    interface Clock clk;
    interface Reset rst;
    interface device_ifc device;
endinterface

//exports the reset so synthesized callers can preserve method reset associations and bsc does not complain
function m#(DiffClockAdapter_ifc#(ifc)) wrap_diff_clk_with_reset(function m#(ifc) inner(), Clock clk_p, Clock clk_n) provisos(IsModule#(m, __c));
    return module#(DiffClockAdapter_ifc#(ifc));
        let i_diff   <- clk_diff_in(clk_p, clk_n);
        let sys_clk  <- clk_buf(i_diff);
        let sys_rst  <- mkAsyncResetFromCR(2, sys_clk);
        let wrapped  <- inner(clocked_by sys_clk, reset_by sys_rst);

        interface clk = sys_clk;
        interface rst = sys_rst;
        interface device = wrapped;
    endmodule;
endfunction

//convenience wrapper that drops clock and reset from the interface
function m#(ifc) wrap_diff_clk(function m#(ifc) inner(), Clock clk_p, Clock clk_n) provisos(IsModule#(m, __c));
    return module#(ifc);
        let wrapped <- wrap_diff_clk_with_reset(inner, clk_p, clk_n);
        return wrapped.device;
    endmodule;
endfunction

endpackage
