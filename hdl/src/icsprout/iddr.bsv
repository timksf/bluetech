package iddr;

import CellIfc :: *;
import ics55_stdcell :: *;

//DDR input from cells, the structure of common/rtl/iddr_generic.v: d is sampled on the rising
//edge and on the following falling edge, both samples are presented after the next rising edge
module iddr#(Bit#(1) d)(Iddr_ifc);
    let i_rise   <- ics55_dff(d);
    let i_fall   <- ics55_dffn(d);
    let i_q_rise <- ics55_dff(i_rise);
    let i_q_fall <- ics55_dff(i_fall);

    method rise = i_q_rise;
    method fall = i_q_fall;
endmodule

endpackage
