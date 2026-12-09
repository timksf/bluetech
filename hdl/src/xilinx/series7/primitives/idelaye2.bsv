package idelaye2;

import Clocks :: *;
import Vector :: *;

//fixed-tap 7-series input delay, pad -> IDATAIN -> DATAOUT, every IDELAYE2 needs an IDELAYCTRL with the same REFCLK frequency
typedef struct {
    Integer p_IDELAY_VALUE;         //0..31 taps, about 78 ps each at 200 MHz REFCLK
    Real    p_REFCLK_FREQUENCY;     //MHz
    String  p_HIGH_PERFORMANCE_MODE;
} IDELAYE2_Fixed_Config;

function IDELAYE2_Fixed_Config idelaye2_fixed_cfg(Integer taps) = IDELAYE2_Fixed_Config {
    p_IDELAY_VALUE:          taps,
    p_REFCLK_FREQUENCY:      200.0,
    p_HIGH_PERFORMANCE_MODE: "FALSE"
};

interface IDELAYE2_Fixed_ifc;
    method Action  i(Bit#(1) b);
    method Bit#(1) o;
endinterface

import "BVI" IDELAYE2 =
module idelaye2_fixed_raw#(IDELAYE2_Fixed_Config cfg)(IDELAYE2_Fixed_ifc);
    parameter IDELAY_TYPE           = "FIXED";
    parameter DELAY_SRC             = "IDATAIN";
    parameter SIGNAL_PATTERN        = "DATA";
    parameter IDELAY_VALUE          = cfg.p_IDELAY_VALUE;
    parameter REFCLK_FREQUENCY      = cfg.p_REFCLK_FREQUENCY;
    parameter HIGH_PERFORMANCE_MODE = cfg.p_HIGH_PERFORMANCE_MODE;

    //the clock only gives the methods a domain, it is not connected
    default_clock clk();
    default_reset no_reset;

    port C          = Bit#(1)'(0);
    port CE         = Bit#(1)'(0);
    port INC        = Bit#(1)'(0);
    port LD         = Bit#(1)'(0);
    port LDPIPEEN   = Bit#(1)'(0);
    port REGRST     = Bit#(1)'(0);
    port CINVCTRL   = Bit#(1)'(0);
    port DATAIN     = Bit#(1)'(0);
    port CNTVALUEIN = Bit#(5)'(0);

    method i(IDATAIN) enable((*inhigh*) EN_i);
    method DATAOUT o;

    path(IDATAIN, DATAOUT);
    schedule (i, o) CF (i, o);
endmodule

module idelaye2_fixed#(IDELAYE2_Fixed_Config cfg)(IDELAYE2_Fixed_ifc);
    let _int <- idelaye2_fixed_raw(cfg);
    return _int;
endmodule

(* always_enabled *)
interface IDELAYE2s_Fixed_ifc#(numeric type n);
    method Action  i(Bit#(n) b);
    method Bit#(n) o;
endinterface

module idelaye2s_fixed#(IDELAYE2_Fixed_Config cfg)(IDELAYE2s_Fixed_ifc#(n));
    Vector#(n, IDELAYE2_Fixed_ifc) i_delays <- replicateM(idelaye2_fixed(cfg));

    function Bit#(1) get_o(IDELAYE2_Fixed_ifc d) = d.o;

    method Action i(Bit#(n) b);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            i_delays[idx].i(b[idx]);
    endmethod

    method o = pack(map(get_o, i_delays));
endmodule

//run-time loadable 7-series input delay, pad -> IDATAIN -> DATAOUT; the current clock is C, load sets the tap count
//from CNTVALUEIN in the cycle it is called and taps reports the active count
typedef struct {
    Real    p_REFCLK_FREQUENCY;     //MHz
    String  p_HIGH_PERFORMANCE_MODE;
} IDELAYE2_VarLoad_Config;

function IDELAYE2_VarLoad_Config idelaye2_var_load_cfg() = IDELAYE2_VarLoad_Config {
    p_REFCLK_FREQUENCY:      200.0,
    p_HIGH_PERFORMANCE_MODE: "TRUE"
};

(* always_ready *)
interface IDELAYE2_VarLoad_ifc;
    (* always_enabled *)
    method Action  i(Bit#(1) b);
    method Action  load(Bit#(5) taps);
    method Bit#(1) o;
    method Bit#(5) taps;
endinterface

import "BVI" IDELAYE2 =
module idelaye2_var_load_raw#(IDELAYE2_VarLoad_Config cfg)(IDELAYE2_VarLoad_ifc);
    parameter IDELAY_TYPE           = "VAR_LOAD";
    parameter DELAY_SRC             = "IDATAIN";
    parameter SIGNAL_PATTERN        = "DATA";
    parameter IDELAY_VALUE          = 0;
    parameter REFCLK_FREQUENCY      = cfg.p_REFCLK_FREQUENCY;
    parameter HIGH_PERFORMANCE_MODE = cfg.p_HIGH_PERFORMANCE_MODE;
    parameter CINVCTRL_SEL          = "FALSE";
    parameter PIPE_SEL              = "FALSE";

    default_clock clk(C, (*unused*) C_GATE);
    default_reset no_reset;

    port CE       = Bit#(1)'(0);
    port INC      = Bit#(1)'(0);
    port LDPIPEEN = Bit#(1)'(0);
    port REGRST   = Bit#(1)'(0);
    port CINVCTRL = Bit#(1)'(0);
    port DATAIN   = Bit#(1)'(0);

    method i(IDATAIN) enable((*inhigh*) EN_i);
    method load(CNTVALUEIN) enable(LD);
    method DATAOUT o;
    method CNTVALUEOUT taps;

    path(IDATAIN, DATAOUT);
    schedule (i, o, taps) CF (i, o, taps, load);
    schedule load C load;
endmodule

module idelaye2_var_load#(IDELAYE2_VarLoad_Config cfg)(IDELAYE2_VarLoad_ifc);
    let _int <- idelaye2_var_load_raw(cfg);
    return _int;
endmodule

//calibrates the IDELAYE2 taps of its region, REFCLK is the current clock and RST the inverted current reset, so hold reset until REFCLK is stable
interface IDELAYCTRL_ifc;
    method Bool rdy;
endinterface

import "BVI" IDELAYCTRL =
module idelayctrl_raw#(Reset rst_high)(IDELAYCTRL_ifc);
    default_clock refclk(REFCLK, (*unused*) REFCLK_GATE);
    default_reset no_reset;
    input_reset rst(RST) = rst_high;

    method RDY rdy reset_by(no_reset);
    schedule rdy CF rdy;
endmodule

module idelayctrl(IDELAYCTRL_ifc);
    let rst_n   <- exposeCurrentReset;
    let rst     <- mkResetInverter(rst_n);
    let _int    <- idelayctrl_raw(rst);
    return _int;
endmodule

endpackage
