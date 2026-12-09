package io_buf_drive;

import DefaultValue :: *;

import CellIfc :: *;
import pdbsdu :: *;

//PDBSDU with drive code 0, 3 or 7 (relative strength 1, 4, 9) for PAD_DRIVE_LOW, MID or HIGH, other settings default
module io_buf_drive#(PadDrive_t drive)(IOBuf_ifc);
    PDBSDU_Config cfg = defaultValue;
    cfg.drive = case(drive) PAD_DRIVE_LOW: 0; PAD_DRIVE_MID: 3; PAD_DRIVE_HIGH: 7; endcase;
    let i_pad <- pdbsdu(cfg);
    return i_pad;
endmodule

endpackage
