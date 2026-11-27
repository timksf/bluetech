package io_buf_drive;

import DefaultValue :: *;
import CellIfc :: *;
import pbmux :: *;

//P65_1233_PBMUX at 2, 8 or 16 mA for PAD_DRIVE_LOW, MID or HIGH, other settings default
module io_buf_drive#(PadDrive_t drive)(IOBuf_ifc);
    PBMUX_Config cfg = defaultValue;
    cfg.drive_ma = case(drive) PAD_DRIVE_LOW: 2; PAD_DRIVE_MID: 8; PAD_DRIVE_HIGH: 16; endcase;
    let i_pad <- pbmux(cfg);
    return i_pad;
endmodule

endpackage
