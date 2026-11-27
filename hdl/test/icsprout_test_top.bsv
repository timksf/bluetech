package icsprout_test_top;

import DefaultValue :: *;

import CellIfc :: *;
`ifdef TECH_ICSPROUT_ICS55V1
import pbmux :: *;
import p65_1233 :: *;
`else
import pdbsdu :: *;
import ic055l :: *;
`endif

//instantiates every icsprout pad primitive of the selected family once, with non-default settings,
//elaborated by make check next to tech_test_top
interface IcsproutTestTop_ifc;
    method Bit#(1) in_pad;
    method Bit#(1) in_st_pad;
    method Bit#(1) out_pad;
    method Bit#(1) od_pad;
    method Bit#(1) xout;
    method Bit#(1) pad_i;
    method Bit#(1) od_i;

    interface Inout#(Bit#(1)) tri_io;
    interface Inout#(Bit#(1)) pad_io;
    interface Inout#(Bit#(1)) od_io;
    interface Inout#(Bit#(1)) ana_pad;
`ifdef TECH_ICSPROUT_ICS55V1
    interface Inout#(Bit#(1)) ana_a;
    interface Inout#(Bit#(1)) ana5_pad;
    interface Inout#(Bit#(1)) ana5_a;
`else
    interface Inout#(Bit#(1)) anai_pad;
    interface Inout#(Bit#(1)) anac_pad;
    method Bit#(1) xout_fr;
    interface Clock clk_osc_fr;
`endif
    interface Clock clk_osc;
endinterface

(* synthesize *)
module icsprout_test_top#(Bit#(1) din, Bit#(1) xin, Bool en, Bit#(1) o, Bool oe)(IcsproutTestTop_ifc);
`ifdef TECH_ICSPROUT_ICS55V1
    PBMUX_Config cfg_st  = PBMUX_Config { drive_ma: 16, pull: PBMUX_PullUp, schmitt: True, open_drain: False };
    PBMUX_Config cfg_od  = PBMUX_Config { drive_ma: 2, pull: PBMUX_PullDown, schmitt: False, open_drain: True };

    let i_in     <- pbmux_in(defaultValue, din);
    let i_in_st  <- pbmux_in(cfg_st, din);
    let i_out    <- pbmux_out(cfg_st, din);
    let i_od     <- pbmux_out(cfg_od, din);
    let i_tri    <- pbmux_triout(cfg_st);
    let i_pad    <- pbmux(cfg_st);
    let i_od_pad <- pbmux(cfg_od);
    let i_osc    <- p65_pwe(xin, en);
    let i_ana    <- p65_par;
    let i_ana5   <- p65_par_5;
`else
    PDBSDU_Config cfg_st = PDBSDU_Config { drive: 7, pull: PDBSDU_PullUp, schmitt: True, open_drain: False };
    PDBSDU_Config cfg_od = PDBSDU_Config { drive: 1, pull: PDBSDU_PullDown, schmitt: False, open_drain: True };

    let i_in     <- pdbsdu_in(defaultValue, din);
    let i_in_st  <- pdisdu(cfg_st, din);
    let i_out    <- pdbsdu_out(cfg_st, din);
    let i_od     <- pdbsdu_out(cfg_od, din);
    let i_tri    <- pdbsdu_triout(cfg_st);
    let i_pad    <- pdbsdu(cfg_st);
    let i_od_pad <- pdbsdu(cfg_od);
    let i_osc    <- poscx(xin, en);
    let i_osc_fr <- poscxfr(xin, en);
    let i_ana    <- pana2;
    let i_anai   <- pana2i;
    let i_anac   <- pana2c;
`endif

    (* fire_when_enabled, no_implicit_conditions *)
    rule r_drive;
        i_tri.o(o);
        i_tri.oe(oe);
        i_pad.o(o);
        i_pad.oe(oe);
        i_od_pad.o(o);
        i_od_pad.oe(oe);
    endrule

    method in_pad    = i_in;
    method in_st_pad = i_in_st;
    method out_pad   = i_out;
    method od_pad    = i_od;
    method xout      = i_osc.xout;
    method pad_i     = i_pad.i;
    method od_i      = i_od_pad.i;

    interface tri_io   = i_tri.io;
    interface pad_io   = i_pad.io;
    interface od_io    = i_od_pad.io;
    interface ana_pad  = i_ana.pad;
`ifdef TECH_ICSPROUT_ICS55V1
    interface ana_a    = i_ana.a;
    interface ana5_pad = i_ana5.pad;
    interface ana5_a   = i_ana5.a;
`else
    interface anai_pad = i_anai.pad;
    interface anac_pad = i_anac.pad;
    method xout_fr     = i_osc_fr.xout;
    interface clk_osc_fr = i_osc_fr.clk;
`endif
    interface clk_osc  = i_osc.clk;
endmodule

endpackage
