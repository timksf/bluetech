package out_buf;

import Vector :: *;

//P65_1233_PBMUX per bit as output: 8 mA driver (DS1/DS0 are active low), input buffer off,
//the analog pin and the supply pins are left unconnected
import "BVI" P65_1233_PBMUX =
module pbmux_out_raw#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port I   = d;
    port OE  = 1'b1;
    port IE  = 1'b0;
    port CS  = 1'b1;
    port OD  = 1'b0;
    port PU  = 1'b0;
    port PD  = 1'b0;
    port DS1 = 1'b1;
    port DS0 = 1'b0;
    method PAD _read;

    path(I, PAD);
    schedule _read CF _read;
endmodule

module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- pbmux_out_raw(d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
