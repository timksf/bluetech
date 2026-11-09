package delayf;

import Vector :: *;

//fixed ECP5 delay, taps and placement must be selected for the target IO path
typedef struct {
    String  p_DEL_MODE;
    Integer p_DEL_VALUE;
} DELAYF_Fixed_Config;

function DELAYF_Fixed_Config delayf_fixed_cfg(Integer taps) = DELAYF_Fixed_Config {
    p_DEL_MODE:  "USER_DEFINED",
    p_DEL_VALUE: taps
};

(* always_enabled *)
interface DELAYF_Fixed_ifc;
    method Action  i(Bit#(1) b);
    method Bit#(1) o;
endinterface

import "BVI" DELAYF =
module delayf_fixed_raw#(DELAYF_Fixed_Config cfg)(DELAYF_Fixed_ifc);
    parameter DEL_MODE  = cfg.p_DEL_MODE;
    parameter DEL_VALUE = cfg.p_DEL_VALUE;

    default_clock clk();
    default_reset no_reset;

    port LOADN     = Bit#(1)'(1);
    port MOVE      = Bit#(1)'(0);
    port DIRECTION = Bit#(1)'(0);

    method i(A) enable((*inhigh*) EN_i);
    method Z o;

    path(A, Z);
    schedule (i, o) CF (i, o);
endmodule

module delayf_fixed#(DELAYF_Fixed_Config cfg)(DELAYF_Fixed_ifc);
    let i_delay <- delayf_fixed_raw(cfg);
    return i_delay;
endmodule

(* always_enabled *)
interface DELAYFs_Fixed_ifc#(numeric type n);
    method Action  i(Bit#(n) b);
    method Bit#(n) o;
endinterface

module delayfs_fixed#(DELAYF_Fixed_Config cfg)(DELAYFs_Fixed_ifc#(n));
    Vector#(n, DELAYF_Fixed_ifc) i_delays <- replicateM(delayf_fixed(cfg));

    function Bit#(1) get_o(DELAYF_Fixed_ifc d) = d.o;

    method Action i(Bit#(n) bs);
        for(Integer idx = 0; idx < valueOf(n); idx = idx + 1)
            i_delays[idx].i(bs[idx]);
    endmethod
    method o = pack(map(get_o, i_delays));
endmodule

endpackage
