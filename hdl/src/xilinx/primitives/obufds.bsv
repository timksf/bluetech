package obufds;

import DefaultValue :: *;

interface OBUFDS_ifc;
    method Bit#(1) o;
    method Bit#(1) ob;
endinterface

typedef struct {
    String p_IOSTANDARD;
    String p_SLEW;
} OBUFDS_Config;

instance DefaultValue#(OBUFDS_Config);
    function defaultValue = OBUFDS_Config {
        p_IOSTANDARD: "DEFAULT",
        p_SLEW:       "SLOW"
    };
endinstance

import "BVI" OBUFDS =
module obufds#(OBUFDS_Config cfg, Bit#(1) i)(OBUFDS_ifc);
    parameter IOSTANDARD = cfg.p_IOSTANDARD;
    parameter SLEW       = cfg.p_SLEW;

    default_clock clk();
    default_reset rst();

    port I = i;
    method O  o clocked_by(no_clock) reset_by(no_reset);
    method OB ob clocked_by(no_clock) reset_by(no_reset);

    path(I, O);
    path(I, OB);
    schedule (o, ob) CF (o, ob);
endmodule

endpackage
