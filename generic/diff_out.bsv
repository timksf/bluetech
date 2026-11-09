package diff_out;

import CellIfc :: *;

//differential output, the generic version drives d and its inverse
module diff_out#(Bit#(n) d)(DiffOut_ifc#(n));
    method p = d;
    method n = ~d;
endmodule

endpackage
