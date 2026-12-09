package ehxplll;

import Clocks :: *;
import DefaultValue :: *;

//static frequency/phase configuration, use ecppll to select legal divider values
//the supplied reset is active high, output clocks are separate domains
typedef struct {
    Integer  p_CLKI_DIV;
    Integer  p_CLKFB_DIV;
    Integer  p_CLKOP_DIV;
    String   p_CLKOP_ENABLE;
    Integer  p_CLKOP_CPHASE;
    Integer  p_CLKOP_FPHASE;
    Integer  p_CLKOS_DIV;
    String   p_CLKOS_ENABLE;
    Integer  p_CLKOS_CPHASE;
    Integer  p_CLKOS_FPHASE;
    Integer  p_CLKOS2_DIV;
    String   p_CLKOS2_ENABLE;
    Integer  p_CLKOS2_CPHASE;
    Integer  p_CLKOS2_FPHASE;
    Integer  p_CLKOS3_DIV;
    String   p_CLKOS3_ENABLE;
    Integer  p_CLKOS3_CPHASE;
    Integer  p_CLKOS3_FPHASE;
    String   p_FEEDBK_PATH;
    String   p_PLLRST_ENA;
} EHXPLLL_Config;

interface EHXPLLL_ifc;
    interface Clock clkop;
    interface Clock clkos;
    interface Clock clkos2;
    interface Clock clkos3;
    interface Clock clkintfb;
    method Bool locked;
endinterface

import "BVI" EHXPLLL =
module ehxplll_raw#(EHXPLLL_Config cfg, Clock clki, Clock clkfb, Reset rst_high)(EHXPLLL_ifc);
    parameter CLKI_DIV           = cfg.p_CLKI_DIV;
    parameter CLKFB_DIV          = cfg.p_CLKFB_DIV;
    parameter CLKOP_DIV          = cfg.p_CLKOP_DIV;
    parameter CLKOP_ENABLE       = cfg.p_CLKOP_ENABLE;
    parameter CLKOP_CPHASE       = cfg.p_CLKOP_CPHASE;
    parameter CLKOP_FPHASE       = cfg.p_CLKOP_FPHASE;
    parameter CLKOS_DIV          = cfg.p_CLKOS_DIV;
    parameter CLKOS_ENABLE       = cfg.p_CLKOS_ENABLE;
    parameter CLKOS_CPHASE       = cfg.p_CLKOS_CPHASE;
    parameter CLKOS_FPHASE       = cfg.p_CLKOS_FPHASE;
    parameter CLKOS2_DIV         = cfg.p_CLKOS2_DIV;
    parameter CLKOS2_ENABLE      = cfg.p_CLKOS2_ENABLE;
    parameter CLKOS2_CPHASE      = cfg.p_CLKOS2_CPHASE;
    parameter CLKOS2_FPHASE      = cfg.p_CLKOS2_FPHASE;
    parameter CLKOS3_DIV         = cfg.p_CLKOS3_DIV;
    parameter CLKOS3_ENABLE      = cfg.p_CLKOS3_ENABLE;
    parameter CLKOS3_CPHASE      = cfg.p_CLKOS3_CPHASE;
    parameter CLKOS3_FPHASE      = cfg.p_CLKOS3_FPHASE;
    parameter FEEDBK_PATH        = cfg.p_FEEDBK_PATH;
    parameter PLLRST_ENA         = cfg.p_PLLRST_ENA;

    default_clock no_clock;
    default_reset no_reset;

    input_clock clki(CLKI, (*unused*) clki_gate) = clki;
    input_clock clkfb(CLKFB, (*unused*) clkfb_gate) = clkfb;
    input_reset rst(RST) clocked_by(no_clock) = rst_high;

    output_clock clkop(CLKOP);
    output_clock clkos(CLKOS);
    output_clock clkos2(CLKOS2);
    output_clock clkos3(CLKOS3);
    output_clock clkintfb(CLKINTFB);

    port PHASESEL0    = Bit#(1)'(0);
    port PHASESEL1    = Bit#(1)'(0);
    port PHASEDIR     = Bit#(1)'(0);
    port PHASESTEP    = Bit#(1)'(0);
    port PHASELOADREG = Bit#(1)'(0);
    port STDBY        = Bit#(1)'(0);
    port PLLWAKESYNC  = Bit#(1)'(0);
    port ENCLKOP      = Bit#(1)'(0);
    port ENCLKOS      = Bit#(1)'(0);
    port ENCLKOS2     = Bit#(1)'(0);
    port ENCLKOS3     = Bit#(1)'(0);

    method LOCK locked clocked_by(no_clock) reset_by(no_reset);
    schedule locked CF locked;
endmodule

module ehxplll#(EHXPLLL_Config cfg, Clock clki, Clock clkfb, Reset rst_high)(EHXPLLL_ifc);
    let i_pll <- ehxplll_raw(cfg, clki, clkfb, rst_high);
    return i_pll;
endmodule

instance DefaultValue#(EHXPLLL_Config);
    defaultValue = EHXPLLL_Config {
        p_CLKI_DIV:            1,
        p_CLKFB_DIV:           1,
        p_CLKOP_DIV:           8,
        p_CLKOP_ENABLE:        "ENABLED",
        p_CLKOP_CPHASE:        3,
        p_CLKOP_FPHASE:        0,
        p_CLKOS_DIV:           8,
        p_CLKOS_ENABLE:        "DISABLED",
        p_CLKOS_CPHASE:        3,
        p_CLKOS_FPHASE:        0,
        p_CLKOS2_DIV:          8,
        p_CLKOS2_ENABLE:       "DISABLED",
        p_CLKOS2_CPHASE:       3,
        p_CLKOS2_FPHASE:       0,
        p_CLKOS3_DIV:          8,
        p_CLKOS3_ENABLE:       "DISABLED",
        p_CLKOS3_CPHASE:       3,
        p_CLKOS3_FPHASE:       0,
        p_FEEDBK_PATH:         "INT_OP",
        p_PLLRST_ENA:          "ENABLED"
    };
endinstance

endpackage
