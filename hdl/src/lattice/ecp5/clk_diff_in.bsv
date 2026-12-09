package clk_diff_in;

import ilvds :: *;

module clk_diff_in#(Clock clk_p, Clock clk_n)(Clock);
    let _c <- ilvds_clock(clk_p, clk_n);
    return _c;
endmodule

endpackage
