package jtagg;

import Clocks :: *;
import DefaultValue :: *;

typedef struct {
    String p_ER1;
    String p_ER2;
} JTAGG_Config;

instance DefaultValue#(JTAGG_Config);
    function defaultValue = JTAGG_Config { p_ER1: "ENABLED", p_ER2: "ENABLED" };
endinstance

(* always_enabled *)
interface JTAGG_ifc;
    interface Clock jtck;
    method Bit#(1) tdo;

    method Action jtdo1(Bit#(1) b);
    method Action jtdo2(Bit#(1) b);
    method Bit#(1) jtdi;
    method Bool jrti1;
    method Bool jrti2;
    method Bool jshift;
    method Bool jupdate;
    method Bool jrst_n;
    method Bool jce1;
    method Bool jce2;
endinterface

import "BVI" JTAGG =
module jtagg_raw#(JTAGG_Config cfg, Clock tck, Bit#(1) tms, Bit#(1) tdi)(JTAGG_ifc);
    parameter ER1 = cfg.p_ER1;
    parameter ER2 = cfg.p_ER2;

    default_clock control_clk();
    default_reset control_rst();

    //dedicated TAP pads must be connected at the FPGA top
    input_clock tck(TCK, (*unused*) tck_gate) = tck;
    output_clock jtck(JTCK);
    ancestor(jtck, tck);

    port TMS clocked_by(control_clk) reset_by(control_rst) = tms;
    port TDI clocked_by(control_clk) reset_by(control_rst) = tdi;
    method TDO tdo clocked_by(no_clock) reset_by(no_reset);

    method jtdo1(JTDO1) enable((*inhigh*) EN_jtdo1) clocked_by(jtck) reset_by(no_reset);
    method jtdo2(JTDO2) enable((*inhigh*) EN_jtdo2) clocked_by(jtck) reset_by(no_reset);
    method JTDI jtdi clocked_by(no_clock) reset_by(no_reset);
    method JRTI1 jrti1 clocked_by(no_clock) reset_by(no_reset);
    method JRTI2 jrti2 clocked_by(no_clock) reset_by(no_reset);
    method JSHIFT jshift clocked_by(no_clock) reset_by(no_reset);
    method JUPDATE jupdate clocked_by(no_clock) reset_by(no_reset);
    method JRSTN jrst_n clocked_by(no_clock) reset_by(no_reset);
    method JCE1 jce1 clocked_by(no_clock) reset_by(no_reset);
    method JCE2 jce2 clocked_by(no_clock) reset_by(no_reset);

    schedule (tdo, jtdo1, jtdo2, jtdi, jrti1, jrti2, jshift, jupdate, jrst_n, jce1, jce2) CF (tdo, jtdo1, jtdo2, jtdi, jrti1, jrti2, jshift, jupdate, jrst_n, jce1, jce2);
endmodule

module jtagg#(JTAGG_Config cfg, Clock tck, Bit#(1) tms, Bit#(1) tdi)(JTAGG_ifc);
    let i_jtag <- jtagg_raw(cfg, tck, tms, tdi);
    return i_jtag;
endmodule

endpackage
