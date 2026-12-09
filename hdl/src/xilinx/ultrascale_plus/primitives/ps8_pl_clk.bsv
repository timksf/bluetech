package ps8_pl_clk;

import Clocks :: *;

interface PS8PlClk_ifc;
    interface Clock clk_o;
endinterface

import "BVI" ps8_pl_clk =
module ps8_pl_clk_raw(PS8PlClk_ifc);
    default_clock no_clock;
    default_reset no_reset;
    output_clock clk_o(clk_o);
endmodule

//PL clock 0 of a Zynq UltraScale+ through BUFG_PS, the frequency is set by the boot firmware (100 MHz on a Kria SOM)
module ps8_pl_clk(Clock);
    let i_ps8 <- ps8_pl_clk_raw;
    return i_ps8.clk_o;
endmodule

endpackage
