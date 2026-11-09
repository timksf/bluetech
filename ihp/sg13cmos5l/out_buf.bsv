package out_buf;

import Vector :: *;

//sg13cmos5l_io 4 mA output pad per bit, the IO and core supply pins are left to the pad ring flow
import "BVI" sg13cmos5l_IOPadOut4mA =
module iopadout_raw#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port c2p = d;
    method pad _read;

    path(c2p, pad);
    schedule _read CF _read;
endmodule

module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- iopadout_raw(d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
