package io_buf;

import DefaultValue :: *;
import CellIfc :: *;
import pbmux :: *;

//P65_1233_PBMUX with default config (8 mA, CMOS input), use pbmux directly for other settings
module io_buf(IOBuf_ifc);
    let i_pad <- pbmux(defaultValue);
    return i_pad;
endmodule

endpackage
