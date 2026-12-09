package clk_buf;

import bufg :: *;

module clk_buf#(Clock clk_i)(Clock);
    let _c <- bufg_clock(clk_i);
    return _c;
endmodule

endpackage
