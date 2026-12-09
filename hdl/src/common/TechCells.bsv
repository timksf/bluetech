package TechCells;

//all portable cells in one import, each cell package is resolved through the search path set by
//BlueTech.mk, so a cell found in a TECH level is used and the generic one otherwise
//only the cell modules are exported, technology specific helpers (*_raw) stay hidden

import BRAMCore :: *;
import CellIfc :: *;
import TechInfo :: *;
import buffer :: *;
import flop :: *;
import sync2 :: *;
import rst_sync :: *;
import clk_buf :: *;
import clk_inv :: *;
import clk_gate :: *;
import clk_mux2 :: *;
import clk_diff_in :: *;
import clk_out :: *;
import oddr :: *;
import oserdes :: *;
import iddr :: *;
import in_buf :: *;
import in_pad :: *;
import out_buf :: *;
import io_buf :: *;
import out_buf_drive :: *;
import io_buf_drive :: *;
import diff_in :: *;
import diff_out :: *;
import sram_1p :: *;
import sram_2p :: *;
import regfile :: *;

export BRAM_PORT(..);
export BRAM_DUAL_PORT(..);
export CellIfc :: *;
export TechInfo :: *;
export buffer;
export flop;
export sync2_from_cc;
export sync2_to_cc;
export rst_sync;
export clk_buf;
export clk_inv;
export clk_gate;
export clk_mux2;
export clk_diff_in;
export clk_out;
export oddr;
export oserdes;
export iddr;
export in_buf;
export in_pad;
export out_buf;
export io_buf;
export out_buf_drive;
export io_buf_drive;
export diff_in;
export diff_out;
export sram_1p;
export sram_2p;
export regfile;

endpackage
