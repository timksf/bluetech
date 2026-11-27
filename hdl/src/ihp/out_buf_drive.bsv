package out_buf_drive;

import Vector :: *;
import CellIfc :: *;
import iopad :: *;

//IOPadOut4mA, 16mA or 30mA per bit for PAD_DRIVE_LOW, MID or HIGH
module out_buf_drive#(PadDrive_t drive, Bit#(n) d)(ReadOnly#(Bit#(n)));
    Integer drive_ma = case(drive) PAD_DRIVE_LOW: 4; PAD_DRIVE_MID: 16; PAD_DRIVE_HIGH: 30; endcase;
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- iopad_out(drive_ma, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
