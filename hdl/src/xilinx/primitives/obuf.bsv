package obuf;

import "BVI" OBUF =
module obuf#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port I = d;
    method O _read clocked_by(no_clock) reset_by(no_reset);

    path(I, O);
    schedule _read CF _read;
endmodule

endpackage
