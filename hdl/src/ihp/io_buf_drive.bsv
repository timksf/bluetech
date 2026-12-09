package io_buf_drive;

import CellIfc :: *;
import iopad :: *;

//IOPadInOut4mA, 16mA or 30mA for PAD_DRIVE_LOW, MID or HIGH
module io_buf_drive#(PadDrive_t drive)(IOBuf_ifc);
    Integer drive_ma = case(drive) PAD_DRIVE_LOW: 4; PAD_DRIVE_MID: 16; PAD_DRIVE_HIGH: 30; endcase;
    let i_pad <- iopad_inout(drive_ma);
    return i_pad;
endmodule

endpackage
