package in_buf;

import Vector :: *;

//P65_1233_PBMUX per bit as input: CMOS input buffer, output driver off,
//the analog pin and the supply pins are left unconnected
import "BVI" P65_1233_PBMUX =
module pbmux_in_raw#(Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port PAD = pad;
    port IE  = 1'b1;
    port CS  = 1'b1;
    port I   = 1'b0;
    port OE  = 1'b0;
    port OD  = 1'b0;
    port PU  = 1'b0;
    port PD  = 1'b0;
    port DS1 = 1'b1;
    port DS0 = 1'b0;
    method C _read;

    path(PAD, C);
    schedule _read CF _read;
endmodule

module in_buf#(Bit#(n) pad)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pbmux_in_raw(pad[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
