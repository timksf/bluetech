package clk_diff_in;

import DefaultValue :: *;
import ibufds :: *;

module clk_diff_in#(Clock clk_p, Clock clk_n)(Clock);
    let _c <- ibufds_clock(defaultValue, clk_p, clk_n);
    return _c;
endmodule

endpackage
