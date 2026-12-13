package ClockWires;

import Clocks :: *;
import Vector :: *;

import CellIfc :: *;

interface ClockWire_ifc;
    interface Clock clk;
    method Action drive(Bit#(1) value);
endinterface

import "BVI" bit_to_clock =
module clock_wire(ClockWire_ifc);
    default_clock control_clk();
    default_reset no_reset;
    output_clock clk(WGET);
    method drive(WVAL) enable((*inhigh*) EN);
    schedule drive C drive;
endmodule

import "BVI" clock_to_bit =
module clock_value#(Clock clk_in)(ReadOnly#(Bit#(1)));
    default_clock no_clock;
    default_reset no_reset;
    input_clock clk_in(WVAL, (*unused*) clk_gate) = clk_in;
    method WGET _read() clocked_by(no_clock) reset_by(no_reset);
    schedule _read CF _read;
endmodule

interface ResetWire_ifc;
    interface Reset rst;
endinterface

import "BVI" bit_to_reset =
module reset_wire#(Bit#(1) reset_n)(ResetWire_ifc);
    default_clock control_clk();
    default_reset control_rst();
    port WVAL clocked_by(control_clk) reset_by(control_rst) = reset_n;
    output_reset rst(WGET) clocked_by(no_clock);
endmodule

import "BVI" bit_to_clock =
module mkClockFromBit#(Bit#(1) value)(ClockOut_ifc);
    default_clock no_clock;
    default_reset no_reset;

    port WVAL = value;
    output_clock clk_o(WGET);
endmodule

//combinational pin value with no clock at the module boundary
import "BVI" clock_to_bit =
module mkPinValue#(Clock core_clk, Bit#(1) value)(ReadOnly#(Bit#(1)));
    default_clock no_clock;
    default_reset no_reset;

    input_clock core_clk() = core_clk;
    port WVAL clocked_by(core_clk) reset_by(no_reset) = value;
    method WGET _read() clocked_by(no_clock) reset_by(no_reset);
    path(WVAL, WGET);
    schedule _read CF _read;
endmodule

//mkPinValue per bit in Verilog, in Bluesim the value keeps its clock
module pin_value#(Clock core_clk, Bit#(n) value)(ReadOnly#(Bit#(n)));
    function Bit#(1) get_pin(ReadOnly#(Bit#(1)) p) = p;

    Bit#(n) pins = value;
    if(genVerilog) begin
        Vector#(n, ReadOnly#(Bit#(1))) i_pins = newVector;
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            i_pins[idx] <- mkPinValue(core_clk, value[idx]);
        pins = pack(map(get_pin, i_pins));
    end

    method _read = pins;
endmodule

/*
 * The clock of a clock gate cell with its enable as the bsc gate, so rules using state in the gated domain do not
 * fire while the gate is off, as with mkGatedClock. gate must be the value the cell latches (the registered enable),
 * the gate of the current clock is ANDed in for nested gates.
 */
import "BVI" clock_add_gate =
module clock_add_gate#(Clock gclk_in, Bool gate)(ClockOut_ifc);
    default_clock clk(CLK, CLK_GATE);
    default_reset no_reset;

    input_clock gclk_in(GCLK_IN) = gclk_in;
    port GATE = gate;
    output_clock clk_o(GCLK, GATE_OUT);
    ancestor(clk_o, clk);

    path(GCLK_IN, GCLK);
    path(GATE, GATE_OUT);
    path(CLK_GATE, GATE_OUT);
endmodule

endpackage
