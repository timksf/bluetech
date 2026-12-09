package io_buf;

import bb :: *;
import CellIfc :: *;

module io_buf(IOBuf_ifc);
    let i_bb <- bb;

    method o = i_bb.o;
    method Action oe(Bool en);
        i_bb.oe(pack(en));
    endmethod
    method i     = i_bb.i;
    interface io = i_bb.io;
endmodule

endpackage
