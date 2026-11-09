package in_buf;

import Vector :: *;

//sg13cmos5l_io input pad per bit, the IO and core supply pins are left to the pad ring flow
import "BVI" sg13cmos5l_IOPadIn =
module iopadin_raw#(Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port pad = pad;
    method p2c _read;

    path(pad, p2c);
    schedule _read CF _read;
endmodule

module in_buf#(Bit#(n) pad)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- iopadin_raw(pad[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
