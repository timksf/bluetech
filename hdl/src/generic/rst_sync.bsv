package rst_sync;

import Clocks :: *;

//reset synchronizer: asserts asynchronously with rst_in, deasserts two edges of the current
//clock after rst_in is released
module rst_sync#(Reset rst_in)(Reset);
    Clock clk <- exposeCurrentClock;
    let r <- mkAsyncReset(2, rst_in, clk);
    return r;
endmodule

endpackage
