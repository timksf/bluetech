package out_buf_drive;

import CellIfc :: *;
import out_buf :: *;

//output pads with a drive strength, technologies without drive settings use their out_buf
module out_buf_drive#(PadDrive_t drive, Bit#(n) d)(ReadOnly#(Bit#(n)));
    let i_pad <- out_buf(d);
    return i_pad;
endmodule

endpackage
