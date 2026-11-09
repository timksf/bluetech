package TechCells;

//all portable cells in one import, each cell package is resolved through the search path set by
//tech.mk, so a cell found in $(TECH) is used and the generic one otherwise
//only the cell modules are exported, technology specific helpers (*_raw) stay hidden

import CellIfc :: *;
import TechInfo :: *;
import buffer :: *;
import flop :: *;
import sync2 :: *;
import clk_buf :: *;
import clk_inv :: *;
import clk_gate :: *;
import clk_mux2 :: *;
import clk_diff_in :: *;
import io_buf :: *;

export CellIfc :: *;
export TechInfo :: *;
export buffer;
export flop;
export sync2_from_cc;
export sync2_to_cc;
export clk_buf;
export clk_inv;
export clk_gate;
export clk_mux2;
export clk_diff_in;
export io_buf;

endpackage
