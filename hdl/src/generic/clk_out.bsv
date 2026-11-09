package clk_out;

import CellIfc :: *;
import oddr :: *;

//forwards clk_i to a pad through the oddr cell of the technology
module clk_out#(Clock clk_i)(ReadOnly#(Bit#(1)));
    let i_oddr <- oddr(clocked_by clk_i, reset_by noReset);

    (* fire_when_enabled, no_implicit_conditions *)
    rule drive;
        i_oddr.write(1, 0);
    endrule

    method _read = i_oddr.q;
endmodule

endpackage
