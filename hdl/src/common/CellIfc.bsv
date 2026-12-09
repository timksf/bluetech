package CellIfc;

//interfaces shared by every technology implementation of the cells,
//each cell lives in its own package (buffer, clk_gate, ...) per technology folder

//single clock output, used by the BVI wrappers of clock cells
interface ClockOut_ifc;
    interface Clock clk_o;
endinterface

//single reset output, used by the BVI wrappers of reset cells
interface ResetOut_ifc;
    interface Reset rst_o;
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

//drive strength of a pad driver, mapped per technology: LOW for static and slow pins, MID for fast signals,
//HIGH the strongest driver for heavy loads; technologies without drive settings ignore it
typedef enum { PAD_DRIVE_LOW, PAD_DRIVE_MID, PAD_DRIVE_HIGH } PadDrive_t deriving(Bits, Eq, FShow);

//DDR output, rise and fall are sampled together on the rising edge, rise is driven while the
//clock is high and fall while it is low; both are 0 in cycles without write
//q is meant for a pad and has no clock
interface Oddr_ifc;
    method Action  write(Bit#(1) rise, Bit#(1) fall);
    method Bit#(1) q;
endinterface

//output serializer, write takes one word per clock and q sends it bit 0 first, two bits per cycle of the
//fast clock (DDR), which runs n/2 times the word clock from the same PLL; the word is 0 in cycles without write
//q is meant for a pad and has no clock
interface Oserdes_ifc#(numeric type n);
    method Action  write(Bit#(n) d);
    method Bit#(1) q;
endinterface

//DDR input, rise is sampled on the rising and fall on the following falling edge,
//both are presented together after the next rising edge
interface Iddr_ifc;
    method Bit#(1) rise;
    method Bit#(1) fall;
endinterface

//input pad as a method of the top, the value has no clock in Verilog and the reader synchronizes it
(* always_ready *)
interface InPad_ifc#(numeric type n);
    (* always_enabled *) method Action  pad(Bit#(n) v);
                         method Bit#(n) i;
endinterface

//differential output pair for pads, p and n have no clock in Verilog
interface DiffOut_ifc#(numeric type w);
    method Bit#(w) p;
    method Bit#(w) n;
endinterface

endpackage
