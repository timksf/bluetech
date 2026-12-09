package out_buf;

import Clocks :: *;

import ClockWires :: *;

//output pad, the generic version is a plain wire
module out_buf#(Bit#(n) d)(ReadOnly#(Bit#(n)));
    Clock              clk   <- exposeCurrentClock;
    ReadOnly#(Bit#(n)) i_pad <- pin_value(clk, d);
    return i_pad;
endmodule

endpackage
