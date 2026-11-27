package io_buf;

import DefaultValue :: *;

import CellIfc :: *;
import pdbsdu :: *;

//PDBSDU with default config (drive code 4, CMOS input), use pdbsdu directly for other settings
module io_buf(IOBuf_ifc);
    let i_pad <- pdbsdu(defaultValue);
    return i_pad;
endmodule

endpackage
