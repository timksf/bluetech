package io_buf;

import CellIfc :: *;

//P65_1233_PBMUX as bidirectional pad: 8 mA driver (DS1/DS0 are active low), CMOS input buffer,
//the analog pin and the supply pins are left unconnected
import "BVI" P65_1233_PBMUX =
module io_buf(IOBuf_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    port IE  = 1'b1;
    port CS  = 1'b1;
    port OD  = 1'b0;
    port PU  = 1'b0;
    port PD  = 1'b0;
    port DS1 = 1'b1;
    port DS0 = 1'b0;

    method o(I)   enable((*inhigh*) EN_o);
    method oe(OE) enable((*inhigh*) EN_oe);
    method C i;

    ifc_inout io(PAD) clocked_by(no_clock) reset_by(no_reset);

    path(I, C);
    path(OE, C);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

endpackage
