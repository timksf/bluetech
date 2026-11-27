package io_buf_drive;

import CellIfc :: *;
import io_buf :: *;

//bidirectional pad with a drive strength, technologies without drive settings use their io_buf
module io_buf_drive#(PadDrive_t drive)(IOBuf_ifc);
    let i_pad <- io_buf;
    return i_pad;
endmodule

endpackage
