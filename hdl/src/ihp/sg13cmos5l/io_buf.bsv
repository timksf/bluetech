package io_buf;

import CellIfc :: *;

//sg13cmos5l_io 4 mA bidirectional pad, the IO and core supply pins are left to the pad ring flow
import "BVI" sg13cmos5l_IOPadInOut4mA =
module io_buf(IOBuf_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    method o(c2p)     enable((*inhigh*) EN_o);
    method oe(c2p_en) enable((*inhigh*) EN_oe);
    method p2c i;

    ifc_inout io(pad) clocked_by(no_clock) reset_by(no_reset);

    path(c2p, p2c);
    path(c2p_en, p2c);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

endpackage
