package io_buf;

import DefaultValue :: *;
import iobuf :: *;
import CellIfc :: *;

module io_buf(IOBuf_ifc);
    let i_iobuf <- iobuf(defaultValue);

    method o = i_iobuf.o;
    method Action oe(Bool en);
        i_iobuf.oe(pack(en));
    endmethod
    method i     = i_iobuf.i;
    interface io = i_iobuf.io;
endmodule

endpackage
