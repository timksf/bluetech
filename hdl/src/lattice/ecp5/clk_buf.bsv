package clk_buf;

import dcca :: *;

module clk_buf#(Clock clk_i)(Clock);
    let _c <- dcca_clock(clk_i);
    return _c;
endmodule

endpackage
