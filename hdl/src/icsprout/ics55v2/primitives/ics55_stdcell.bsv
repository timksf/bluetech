package ics55_stdcell;

import CellIfc :: *;

/*
 * ICsprout55_SC9T_BASIC cells behind the shared icsprout cells, one BVI wrapper per cell function.
 * ics55v1 has a package with the same name and the same modules for its ics55_LLSC_H7C cells.
 * SVT by default; -D ICS55_HVT or -D ICS55_LVT on the bsc command line selects the 9THVT or 9TLVT
 * library, which must then also be the library loaded by synthesis.
 * Flops reset asynchronously with an active low RN/SN, the bsc default reset polarity.
 */

`ifdef ICS55_HVT
`define ICS55_BUF    BUFX1_9THVT
`define ICS55_CLKBUF CLKBUFX2_9THVT
`define ICS55_CLKINV CLKINVX1_9THVT
`define ICS55_ICG    CKGTX1_9THVT
`define ICS55_CLKMUX CLKMX2X1_9THVT
`define ICS55_DFFR   DFFRNQX1_9THVT
`define ICS55_DFFS   DFFSNQX1_9THVT
`define ICS55_DFF    DFFQX1_9THVT
`define ICS55_DFFN   DFFNQX1_9THVT
`elsif ICS55_LVT
`define ICS55_BUF    BUFX1_9TLVT
`define ICS55_CLKBUF CLKBUFX2_9TLVT
`define ICS55_CLKINV CLKINVX1_9TLVT
`define ICS55_ICG    CKGTX1_9TLVT
`define ICS55_CLKMUX CLKMX2X1_9TLVT
`define ICS55_DFFR   DFFRNQX1_9TLVT
`define ICS55_DFFS   DFFSNQX1_9TLVT
`define ICS55_DFF    DFFQX1_9TLVT
`define ICS55_DFFN   DFFNQX1_9TLVT
`else
`define ICS55_BUF    BUFX1_9TSVT
`define ICS55_CLKBUF CLKBUFX2_9TSVT
`define ICS55_CLKINV CLKINVX1_9TSVT
`define ICS55_ICG    CKGTX1_9TSVT
`define ICS55_CLKMUX CLKMX2X1_9TSVT
`define ICS55_DFFR   DFFRNQX1_9TSVT
`define ICS55_DFFS   DFFSNQX1_9TSVT
`define ICS55_DFF    DFFQX1_9TSVT
`define ICS55_DFFN   DFFNQX1_9TSVT
`endif

//flop written every cycle by a rule, d is sampled on the rising edge
(* always_ready *)
interface Ics55Dff_ifc;
    method Action  d(Bit#(1) b);
    method Bit#(1) q;
endinterface

import "BVI" `ICS55_BUF =
module ics55_buf#(Bit#(1) a)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port A = a;
    method Y _read;

    path(A, Y);
    schedule _read CF _read;
endmodule

import "BVI" `ICS55_CLKBUF =
module ics55_clkbuf#(Clock clk_i)(ClockOut_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(A, (*unused*) clk_i_gate) = clk_i;
    output_clock clk_o(Y);
    same_family(clk_i, clk_o);

    path(A, Y);
endmodule

import "BVI" `ICS55_CLKINV =
module ics55_clkinv#(Clock clk_i)(ClockOut_ifc);
    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_i(A, (*unused*) clk_i_gate) = clk_i;
    output_clock clk_o(Y);

    path(A, Y);
endmodule

//latch based integrated clock gate, Q = CK & (E | TE) latched while CK is low, TE (scan) tied low
import "BVI" `ICS55_ICG =
module ics55_icg#(Bool gate)(ClockOut_ifc);
    default_clock clk_i(CK);
    default_reset rst();

    port E  = gate;
    port TE = 1'b0;
    output_clock clk_o(Q);
    ancestor(clk_o, clk_i);

    path(CK, Q);
    path(E, Q);
endmodule

//balanced clock mux, not glitch free, S = 1 selects B
import "BVI" `ICS55_CLKMUX =
module ics55_clkmux#(Clock clk0, Clock clk1, Bool sel1)(ClockOut_ifc);
    default_clock ctrl_clk();
    default_reset rst();

    input_clock clk0(A, (*unused*) clk0_gate) = clk0;
    input_clock clk1(B, (*unused*) clk1_gate) = clk1;
    port S = sel1;
    output_clock clk_o(Y);

    path(A, Y);
    path(B, Y);
    path(S, Y);
endmodule

//data mux selected by the current clock: Y = CLK ? b : a, for the DDR output
import "BVI" `ICS55_CLKMUX =
module ics55_clksel#(Bit#(1) a, Bit#(1) b)(ReadOnly#(Bit#(1)));
    default_clock clk(S, (*unused*) clk_gate);
    default_reset rst();

    port A = a;
    port B = b;
    method Y _read clocked_by(no_clock) reset_by(no_reset);

    path(A, Y);
    path(B, Y);
    schedule _read CF _read;
endmodule

//flop resetting to 0
import "BVI" `ICS55_DFFR =
module ics55_dffr(Ics55Dff_ifc);
    default_clock clk(CK, (*unused*) clk_gate);
    default_reset rst(RN) clocked_by(no_clock);

    method d(D) enable((*inhigh*) EN_d);
    method Q q;

    schedule q SB d;
    schedule q CF q;
    schedule d C d;
endmodule

//flop resetting to 1
import "BVI" `ICS55_DFFS =
module ics55_dffs(Ics55Dff_ifc);
    default_clock clk(CK, (*unused*) clk_gate);
    default_reset rst(SN) clocked_by(no_clock);

    method d(D) enable((*inhigh*) EN_d);
    method Q q;

    schedule q SB d;
    schedule q CF q;
    schedule d C d;
endmodule

//flop resetting to 0 with D from an expression
import "BVI" `ICS55_DFFR =
module ics55_dffr_port#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk(CK, (*unused*) clk_gate);
    default_reset rst(RN) clocked_by(no_clock);

    port D = d;
    method Q _read;

    schedule _read CF _read;
endmodule

//flop resetting to 0 whose Q is a reset of the current clock, the last reset synchronizer stage
import "BVI" `ICS55_DFFR =
module ics55_dffr_rst#(Bit#(1) d)(ResetOut_ifc);
    default_clock clk(CK, (*unused*) clk_gate);
    default_reset rst(RN) clocked_by(no_clock);

    port D = d;
    output_reset rst_o(Q) clocked_by(clk);
endmodule

//flop without reset, rising edge
import "BVI" `ICS55_DFF =
module ics55_dff#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk(CK, (*unused*) clk_gate);
    default_reset rst();

    port D = d;
    method Q _read;

    schedule _read CF _read;
endmodule

//flop without reset, falling edge of the current clock
import "BVI" `ICS55_DFFN =
module ics55_dffn#(Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk(CKN, (*unused*) clk_gate);
    default_reset rst();

    port D = d;
    method Q _read;

    schedule _read CF _read;
endmodule

endpackage
