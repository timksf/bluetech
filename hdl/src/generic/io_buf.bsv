package io_buf;

import TriState :: *;
import CellIfc :: *;

module io_buf(IOBuf_ifc);
    Wire#(Bit#(1)) w_o  <- mkDWire(0);
    Wire#(Bool)    w_oe <- mkDWire(False);

    TriState#(Bit#(1)) i_tri <- mkTriState(w_oe, w_o);

    method o(b)  = w_o._write(b);
    method oe(e) = w_oe._write(e);
    method i     = i_tri._read;
    interface io = i_tri.io;
endmodule

endpackage
