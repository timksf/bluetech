package in_pad;

import Clocks :: *;

import CellIfc :: *;
import ClockWires :: *;
import in_buf :: *;

//in_buf behind an action method, pad_clk only gives the method a domain and has to be a clock of the top
module in_pad#(Clock pad_clk)(InPad_ifc#(n));
    Wire#(Bit#(n))     w_pad <- mkDWire(0, clocked_by pad_clk, reset_by noReset);
    ReadOnly#(Bit#(n)) i_buf <- in_buf(w_pad, clocked_by pad_clk, reset_by noReset);
    ReadOnly#(Bit#(n)) i_val <- pin_value(pad_clk, i_buf);

    method pad = w_pad._write;
    method i   = i_val;
endmodule

endpackage
