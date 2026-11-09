package CellIfc;

//interfaces shared by every technology implementation of the cells,
//each cell lives in its own package (buffer, clk_gate, ...) per technology folder

//single clock output, used by the BVI wrappers of clock cells
interface ClockOut_ifc;
    interface Clock clk_o;
endinterface

//clock gate, the gate is registered in the current clock and takes effect one cycle after set_gate
interface ClockGate_ifc;
    method Action set_gate(Bool en);
    interface Clock clk;
endinterface

//two input clock mux, the select is registered in the current clock, False selects clk0
interface ClockMux2_ifc;
    method Action select(Bool sel1);
    interface Clock clk;
endinterface

//per bit two flop synchronizer, bits are synchronized independently, so only use it for
//single bits or gray coded values
interface Sync2_ifc#(numeric type n);
    method Action  send(Bit#(n) d);
    method Bit#(n) read;
endinterface

//bidirectional pad buffer, o drives the pad while oe is True, i is the value seen on the pad
(* always_enabled *)
interface IOBuf_ifc;
    method Action  o(Bit#(1) b);
    method Action  oe(Bool en);
    method Bit#(1) i;

    interface Inout#(Bit#(1)) io;
endinterface

endpackage
