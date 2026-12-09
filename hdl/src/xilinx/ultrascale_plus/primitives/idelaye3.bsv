package idelaye3;

//run-time loadable UltraScale+ input delay in COUNT mode (uncalibrated taps, 0 to 511), pad -> IDATAIN -> DATAOUT
//the current clock is CLK, load sets the tap count from CNTVALUEIN in the cycle it is called and taps reports it
(* always_ready *)
interface IDELAYE3_VarLoad_ifc;
    (* always_enabled *)
    method Action  i(Bit#(1) b);
    method Action  load(Bit#(9) taps);
    method Bit#(1) o;
    method Bit#(9) taps;
endinterface

import "BVI" IDELAYE3 =
module idelaye3_var_load_raw(IDELAYE3_VarLoad_ifc);
    parameter CASCADE          = "NONE";
    parameter DELAY_FORMAT     = "COUNT";
    parameter DELAY_SRC        = "IDATAIN";
    parameter DELAY_TYPE       = "VAR_LOAD";
    parameter DELAY_VALUE      = 0;
    parameter REFCLK_FREQUENCY = 300.0;
    parameter SIM_DEVICE       = "ULTRASCALE_PLUS";
    parameter UPDATE_MODE      = "ASYNC";

    default_clock clk(CLK, (*unused*) clk_gate);
    default_reset no_reset;

    port CASC_IN     = Bit#(1)'(0);
    port CASC_RETURN = Bit#(1)'(0);
    port CE          = Bit#(1)'(0);
    port DATAIN      = Bit#(1)'(0);
    port EN_VTC      = Bit#(1)'(0);
    port INC         = Bit#(1)'(0);
    port RST         = Bit#(1)'(0);

    method i(IDATAIN) enable((*inhigh*) EN_i);
    method load(CNTVALUEIN) enable(LOAD);
    method DATAOUT o;
    method CNTVALUEOUT taps;

    path(IDATAIN, DATAOUT);
    schedule (i, o, taps) CF (i, o, taps, load);
    schedule load C load;
endmodule

module idelaye3_var_load(IDELAYE3_VarLoad_ifc);
    let _int <- idelaye3_var_load_raw;
    return _int;
endmodule

endpackage
