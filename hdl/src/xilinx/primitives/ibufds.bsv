package ibufds;

import Clocks :: *;
import DefaultValue :: *;

(* always_enabled *)
interface IBUFDSClock_ifc;
    interface Clock clk_o;
endinterface

typedef struct {
    String  p_DIFF_TERM;
    String  p_IBUF_LOW_PWR;
    String  p_IOSTANDARD;
} IBUFDS_Config;

instance DefaultValue#(IBUFDS_Config);
    function defaultValue = IBUFDS_Config {
        p_DIFF_TERM: "FALSE",
        p_IBUF_LOW_PWR: "TRUE",
        p_IOSTANDARD: "DEFAULT"
    };
endinstance

import "BVI" IBUFDS =
module ibufds_clock_raw#(IBUFDS_Config cfg, Clock clk_p, Clock clk_n)(IBUFDSClock_ifc);

    parameter DIFF_TERM     = cfg.p_DIFF_TERM;
    parameter IBUF_LOW_PWR  = cfg.p_IBUF_LOW_PWR;
    parameter IOSTANDARD    = cfg.p_IOSTANDARD;

    default_clock no_clock;
    default_reset no_reset;

    input_clock clk_p(I)    = clk_p;
    input_clock clk_n(IB)   = clk_n;

    output_clock clk_o(O);

    path(I,  O);
    path(IB, O);

    same_family(clk_p, clk_o);

endmodule

module ibufds_clock#(IBUFDS_Config cfg, Clock clk_p, Clock clk_n)(Clock);
   let _int <- ibufds_clock_raw(cfg, clk_p, clk_n);
   return _int.clk_o;
endmodule


//data input, same config as the clock version
import "BVI" IBUFDS =
module ibufds#(IBUFDS_Config cfg, Bit#(1) i, Bit#(1) ib)(ReadOnly#(Bit#(1)));
    parameter DIFF_TERM    = cfg.p_DIFF_TERM;
    parameter IBUF_LOW_PWR = cfg.p_IBUF_LOW_PWR;
    parameter IOSTANDARD   = cfg.p_IOSTANDARD;

    default_clock clk();
    default_reset rst();

    port I  = i;
    port IB = ib;
    method O _read;

    path(I, O);
    path(IB, O);
    schedule _read CF _read;
endmodule


endpackage
