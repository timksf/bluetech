package clk_inv;

import CellIfc :: *;
import ics55_stdcell :: *;

//CLKINVX1
module clk_inv#(Clock clk_i)(Clock);
    let i_inv <- ics55_clkinv(clk_i);
    return i_inv.clk_o;
endmodule

endpackage
