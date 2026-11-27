package out_buf_drive;

import Vector :: *;
import DefaultValue :: *;
import CellIfc :: *;
import pbmux :: *;

//P65_1233_PBMUX per bit at 2, 8 or 16 mA for PAD_DRIVE_LOW, MID or HIGH, other settings default
module out_buf_drive#(PadDrive_t drive, Bit#(n) d)(ReadOnly#(Bit#(n)));
    PBMUX_Config cfg = defaultValue;
    cfg.drive_ma = case(drive) PAD_DRIVE_LOW: 2; PAD_DRIVE_MID: 8; PAD_DRIVE_HIGH: 16; endcase;
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pbmux_out(cfg, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
