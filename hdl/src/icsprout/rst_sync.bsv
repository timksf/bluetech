package rst_sync;

import CellIfc :: *;
import ics55_stdcell :: *;

//reset synchronizer from two DFFR cells: asserts asynchronously with rst_in, deasserts two edges
//of the current clock after rst_in is released, like the generic mkAsyncReset(2)
module rst_sync#(Reset rst_in)(Reset);
    let i_meta <- ics55_dffr_port(1'b1, reset_by rst_in);
    let i_sync <- ics55_dffr_rst(i_meta, reset_by rst_in);
    return i_sync.rst_o;
endmodule

endpackage
