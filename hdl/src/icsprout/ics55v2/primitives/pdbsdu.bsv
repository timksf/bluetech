package pdbsdu;

import DefaultValue :: *;

import CellIfc :: *;

/*
 * PDBSDU (bidirectional) and PDISDU (input only) pads of IC055L_GPIO3P3V_CDG, configured statically.
 * The library is characterized for a 2.5 V (2.25-2.75 V) and a 3.3 V (2.97-3.63 V) IO supply; the
 * ICsprout shuttles take 1.2 V core / 2.5 V IO layouts. 30 x 119.5 um, the bond pad is a separate
 * PAD_P50/PAD_P55 macro of IC055L_PAD_1P6M_5IM_T4M2.
 * Supply pins (VDD, VSS, VDDD, VSSD, POC) are left to the pad ring flow, they are not in the Verilog.
 * The pad ring needs PVDD1/PVSS1 (core and pre-driver), PVDD2/PVSS2 (IO post-driver), one PVDDPOC
 * per ring, PCORNER, PFILL* fillers, PCUT between power domains and PCLAMP/PCLAMPC ESD clamps.
 */

typedef enum { PDBSDU_NoPull, PDBSDU_PullUp, PDBSDU_PullDown } PDBSDU_Pull deriving(Bits, Eq);

/*
 * drive is the S2 S1 S0 code, 0 weakest and 7 strongest. The open Liberty does not state currents;
 * its PAD output slopes give relative strengths 1, 2, 3, 4, 6, 7, 8, 9 for codes 0 to 7.
 * PDBSDU has no open drain mode, open_drain drives A = 0 and enables the driver only for a 0.
 */
typedef struct {
    Integer     drive;       //0-7, S2 S1 S0
    PDBSDU_Pull pull;        //weak pull resistor
    Bool        schmitt;     //Schmitt trigger input (ST)
    Bool        open_drain;  //emulated, pad released for 1
} PDBSDU_Config;

instance DefaultValue#(PDBSDU_Config);
    function defaultValue = PDBSDU_Config {
        drive:      4,
        pull:       PDBSDU_NoPull,
        schmitt:    False,
        open_drain: False
    };
endinstance

//tri-state output pad, pad driven with o while oe is True
(* always_enabled *)
interface PDBSDU_TriOut_ifc;
    method Action o(Bit#(1) b);
    method Action oe(Bool en);

    interface Inout#(Bit#(1)) io;
endinterface

function Bit#(3) pdbsdu_s(Integer drive);
    if(drive < 0 || drive > 7) return error("pdbsdu: drive must be 0 to 7, not " + integerToString(drive));
    else                       return fromInteger(drive);
endfunction

function Bit#(1) pdbsdu_pu(PDBSDU_Config cfg) = pack(cfg.pull == PDBSDU_PullUp);
function Bit#(1) pdbsdu_pd(PDBSDU_Config cfg) = pack(cfg.pull == PDBSDU_PullDown);

//input only pad, C = PAD & IE
import "BVI" PDISDU =
module pdisdu#(PDBSDU_Config cfg, Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port PAD = pad;
    port IE  = 1'b1;
    port ST  = pack(cfg.schmitt);
    port PU  = pdbsdu_pu(cfg);
    port PD  = pdbsdu_pd(cfg);
    method C _read;

    path(PAD, C);
    schedule _read CF _read;
endmodule

//PDBSDU as an input, driver and core input both static
import "BVI" PDBSDU =
module pdbsdu_in#(PDBSDU_Config cfg, Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port PAD = pad;
    port IE  = 1'b1;
    port OE  = 1'b0;
    port A   = 1'b0;
    port ST  = pack(cfg.schmitt);
    port PU  = pdbsdu_pu(cfg);
    port PD  = pdbsdu_pd(cfg);
    port S2  = pdbsdu_s(cfg.drive)[2];
    port S1  = pdbsdu_s(cfg.drive)[1];
    port S0  = pdbsdu_s(cfg.drive)[0];
    method C _read;

    path(PAD, C);
    schedule _read CF _read;
endmodule

//output only, input buffer off (C = 0), A and OE from expressions for the open drain variant
import "BVI" PDBSDU =
module pdbsdu_out_raw#(PDBSDU_Config cfg, Bit#(1) a, Bit#(1) en)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port A   = a;
    port OE  = en;
    port IE  = 1'b0;
    port ST  = pack(cfg.schmitt);
    port PU  = pdbsdu_pu(cfg);
    port PD  = pdbsdu_pd(cfg);
    port S2  = pdbsdu_s(cfg.drive)[2];
    port S1  = pdbsdu_s(cfg.drive)[1];
    port S0  = pdbsdu_s(cfg.drive)[0];
    method PAD _read clocked_by(no_clock) reset_by(no_reset);

    path(A, PAD);
    path(OE, PAD);
    schedule _read CF _read;
endmodule

import "BVI" PDBSDU =
module pdbsdu_triout_raw#(PDBSDU_Config cfg)(PDBSDU_TriOut_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    port IE  = 1'b0;
    port ST  = pack(cfg.schmitt);
    port PU  = pdbsdu_pu(cfg);
    port PD  = pdbsdu_pd(cfg);
    port S2  = pdbsdu_s(cfg.drive)[2];
    port S1  = pdbsdu_s(cfg.drive)[1];
    port S0  = pdbsdu_s(cfg.drive)[0];

    method o(A)   enable((*inhigh*) EN_o);
    method oe(OE) enable((*inhigh*) EN_oe);

    ifc_inout io(PAD) clocked_by(no_clock) reset_by(no_reset);

    schedule (o, oe) CF (o, oe);
endmodule

import "BVI" PDBSDU =
module pdbsdu_inout_raw#(PDBSDU_Config cfg)(IOBuf_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    port IE  = 1'b1;
    port ST  = pack(cfg.schmitt);
    port PU  = pdbsdu_pu(cfg);
    port PD  = pdbsdu_pd(cfg);
    port S2  = pdbsdu_s(cfg.drive)[2];
    port S1  = pdbsdu_s(cfg.drive)[1];
    port S0  = pdbsdu_s(cfg.drive)[0];

    method o(A)   enable((*inhigh*) EN_o);
    method oe(OE) enable((*inhigh*) EN_oe);
    method C i;

    ifc_inout io(PAD) clocked_by(no_clock) reset_by(no_reset);

    path(A, C);
    path(OE, C);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

//output only
module pdbsdu_out#(PDBSDU_Config cfg, Bit#(1) d)(ReadOnly#(Bit#(1)));
    ReadOnly#(Bit#(1)) p;
    if(cfg.open_drain) p <- pdbsdu_out_raw(cfg, 1'b0, ~d);
    else               p <- pdbsdu_out_raw(cfg, d, 1'b1);
    return p;
endmodule

//tri-state output, pad driven with o while oe is True
module pdbsdu_triout#(PDBSDU_Config cfg)(PDBSDU_TriOut_ifc);
    Wire#(Bit#(1)) w_o  <- mkDWire(0);
    Wire#(Bool)    w_oe <- mkDWire(False);

    let i_pad <- pdbsdu_triout_raw(cfg);

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_drive;
        i_pad.o(cfg.open_drain ? 1'b0 : w_o);
        i_pad.oe(cfg.open_drain ? w_oe && w_o == 0 : w_oe);
    endrule

    method o(b)  = w_o._write(b);
    method oe(e) = w_oe._write(e);
    interface io = i_pad.io;
endmodule

//bidirectional, pad driven with o while oe is True, i is the value seen on the pad
module pdbsdu#(PDBSDU_Config cfg)(IOBuf_ifc);
    Wire#(Bit#(1)) w_o  <- mkDWire(0);
    Wire#(Bool)    w_oe <- mkDWire(False);

    let i_pad <- pdbsdu_inout_raw(cfg);

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_drive;
        i_pad.o(cfg.open_drain ? 1'b0 : w_o);
        i_pad.oe(cfg.open_drain ? w_oe && w_o == 0 : w_oe);
    endrule

    method o(b)  = w_o._write(b);
    method oe(e) = w_oe._write(e);
    method i     = i_pad.i;
    interface io = i_pad.io;
endmodule

endpackage
