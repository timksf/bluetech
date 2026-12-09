package ibuf;

import "BVI" IBUF =
module ibuf#(Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port I = pad;
    method O _read;

    path(I, O);
    schedule _read CF _read;
endmodule

endpackage
