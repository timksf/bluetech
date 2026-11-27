package pbmux;

import DefaultValue :: *;
import CellIfc :: *;

/*
 * P65_1233_PBMUX 3.3 V bidirectional pad of ICsprout_55LLULP1233_IO, configured statically.
 * 65 x 130 um, VDDIO 2.97-3.63 V. The analog pin A and the supply pins are left unconnected.
 * Do not load the ss m40c, ff 125c and ff m40c IO Liberty corners: their OE -> PAD tables are broken.
 */

typedef enum { PBMUX_NoPull, PBMUX_PullUp, PBMUX_PullDown } PBMUX_Pull deriving (Bits, Eq);

//tri-state output pad, pad driven with o while oe is True
(* always_enabled *)
interface PBMUX_TriOut_ifc;
    method Action o(Bit#(1) b);
    method Action oe(Bool en);

    interface Inout#(Bit#(1)) io;
endinterface

typedef struct {
    Integer    drive_ma;     //2, 8, 10 or 16
    PBMUX_Pull pull;         //weak 50 kOhm pull resistor
    Bool       schmitt;      //Schmitt trigger instead of CMOS input buffer
    Bool       open_drain;   //only drive low, pad released for 1
} PBMUX_Config;

instance DefaultValue#(PBMUX_Config);
    function defaultValue = PBMUX_Config {
        drive_ma:   8,
        pull:       PBMUX_NoPull,
        schmitt:    False,
        open_drain: False
    };
endinstance

//DS1/DS0 are active low: 00 = 16 mA, 01 = 10 mA, 10 = 8 mA, 11 = 2 mA
function Bit#(2) pbmux_ds(Integer drive_ma);
    case(drive_ma)
        16:      return 2'b00;
        10:      return 2'b01;
        8:       return 2'b10;
        2:       return 2'b11;
        default: return error("pbmux: drive_ma must be 2, 8, 10 or 16, not " + integerToString(drive_ma));
    endcase
endfunction

function Bit#(1) pbmux_pu(PBMUX_Config cfg) = pack(cfg.pull == PBMUX_PullUp);
function Bit#(1) pbmux_pd(PBMUX_Config cfg) = pack(cfg.pull == PBMUX_PullDown);
function Bit#(1) pbmux_cs(PBMUX_Config cfg) = pack(!cfg.schmitt);

//input only, output driver off
import "BVI" P65_1233_PBMUX =
module pbmux_in#(PBMUX_Config cfg, Bit#(1) pad)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port PAD = pad;
    port IE  = 1'b1;
    port OE  = 1'b0;
    port I   = 1'b0;
    port CS  = pbmux_cs(cfg);
    port OD  = pack(cfg.open_drain);
    port PU  = pbmux_pu(cfg);
    port PD  = pbmux_pd(cfg);
    port DS1 = pbmux_ds(cfg.drive_ma)[1];
    port DS0 = pbmux_ds(cfg.drive_ma)[0];
    method C _read;

    path(PAD, C);
    schedule _read CF _read;
endmodule

//output only, input buffer off
import "BVI" P65_1233_PBMUX =
module pbmux_out#(PBMUX_Config cfg, Bit#(1) d)(ReadOnly#(Bit#(1)));
    default_clock clk();
    default_reset rst();

    port I   = d;
    port OE  = 1'b1;
    port IE  = 1'b0;
    port CS  = pbmux_cs(cfg);
    port OD  = pack(cfg.open_drain);
    port PU  = pbmux_pu(cfg);
    port PD  = pbmux_pd(cfg);
    port DS1 = pbmux_ds(cfg.drive_ma)[1];
    port DS0 = pbmux_ds(cfg.drive_ma)[0];
    method PAD _read;

    path(I, PAD);
    schedule _read CF _read;
endmodule

//tri-state output, input buffer off
import "BVI" P65_1233_PBMUX =
module pbmux_triout#(PBMUX_Config cfg)(PBMUX_TriOut_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    port IE  = 1'b0;
    port CS  = pbmux_cs(cfg);
    port OD  = pack(cfg.open_drain);
    port PU  = pbmux_pu(cfg);
    port PD  = pbmux_pd(cfg);
    port DS1 = pbmux_ds(cfg.drive_ma)[1];
    port DS0 = pbmux_ds(cfg.drive_ma)[0];

    method o(I)   enable((*inhigh*) EN_o);
    method oe(OE) enable((*inhigh*) EN_oe);

    ifc_inout io(PAD) clocked_by(no_clock) reset_by(no_reset);

    schedule (o, oe) CF (o, oe);
endmodule

//bidirectional, pad driven with o while oe is True, i is the value seen on the pad
import "BVI" P65_1233_PBMUX =
module pbmux#(PBMUX_Config cfg)(IOBuf_ifc);
    //no clock pin, the clock only makes the action methods callable
    default_clock clk();
    default_reset rst();

    port IE  = 1'b1;
    port CS  = pbmux_cs(cfg);
    port OD  = pack(cfg.open_drain);
    port PU  = pbmux_pu(cfg);
    port PD  = pbmux_pd(cfg);
    port DS1 = pbmux_ds(cfg.drive_ma)[1];
    port DS0 = pbmux_ds(cfg.drive_ma)[0];

    method o(I)   enable((*inhigh*) EN_o);
    method oe(OE) enable((*inhigh*) EN_oe);
    method C i;

    ifc_inout io(PAD) clocked_by(no_clock) reset_by(no_reset);

    path(I, C);
    path(OE, C);
    schedule (o, oe, i) CF (o, oe, i);
endmodule

endpackage
