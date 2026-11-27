package out_buf_drive;

import Vector :: *;
import DefaultValue :: *;

import CellIfc :: *;
import pdbsdu :: *;

//PDBSDU per bit with drive code 0, 3 or 7 (relative strength 1, 4, 9) for PAD_DRIVE_LOW, MID or HIGH, other settings default
module out_buf_drive#(PadDrive_t drive, Bit#(n) d)(ReadOnly#(Bit#(n)));
    PDBSDU_Config cfg = defaultValue;
    cfg.drive = case(drive) PAD_DRIVE_LOW: 0; PAD_DRIVE_MID: 3; PAD_DRIVE_HIGH: 7; endcase;
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pdbsdu_out(cfg, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
