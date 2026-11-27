package clk_buf;

import CellIfc :: *;
import ics55_stdcell :: *;

//CLKBUFX2 as the root of a clock net, clock tree synthesis buffers further; ics55v1 has no clock
//buffer cell and keeps the generic pass through
module clk_buf#(Clock clk_i)(Clock);
    let i_buf <- ics55_clkbuf(clk_i);
    return i_buf.clk_o;
endmodule

endpackage
