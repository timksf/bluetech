package io_buf;

import CellIfc :: *;
import iopad :: *;

//sg13cmos5l_IOPadInOut4mA, use iopad_inout directly for 16 or 30 mA
module io_buf(IOBuf_ifc);
    let i_pad <- iopad_inout(4);
    return i_pad;
endmodule

endpackage
