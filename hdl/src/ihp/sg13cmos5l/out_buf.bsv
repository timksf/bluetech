package out_buf;

import Vector :: *;
import iopad :: *;

//sg13cmos5l_IOPadOut4mA per bit, use iopad_out directly for 16 or 30 mA
module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Vector#(n, ReadOnly#(Bit#(1))) pads = newVector;
    for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
        pads[idx] <- iopad_out(4, d[idx]);

    function Bit#(1) get(ReadOnly#(Bit#(1)) b) = b._read;
    method _read = pack(map(get, pads));
endmodule

endpackage
