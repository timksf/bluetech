package dcca;

import Clocks :: *;

interface DCCAClock_ifc;
    interface Clock clk_o;
endinterface

import "BVI" DCCA =
module dcca_raw#(Clock clk_i, Bool gate)(DCCAClock_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(CLKI, (*unused*) clki_gate) = clk_i;
    port CE clocked_by(clk_i) reset_by(no_reset) = gate;
    output_clock clk_o(CLKO);
    ancestor(clk_o, clk_i);

    path(CLKI, CLKO);
    path(CE, CLKO);
endmodule

module dcca_clock#(Clock clk_i)(Clock);
    let i_dcca <- dcca_raw(clk_i, True);
    return i_dcca.clk_o;
endmodule

module dcca_clock_gate#(Clock clk_i, Bool gate)(Clock);
    let i_dcca <- dcca_raw(clk_i, gate);
    return i_dcca.clk_o;
endmodule

endpackage
