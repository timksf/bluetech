package oserdese2;

import Clocks :: *;
import DefaultValue :: *;

//7-series output serializer, D1 leaves first. Data and reset are sampled on CLKDIV, OQ toggles on CLK.
//widths 10 and 14 need a MASTER and a SLAVE whose SHIFTOUT1/2 drive the master's SHIFTIN1/2,
//then the slave's D3..D8 carry the bits after the master's eight (the oserdes cell does this)
typedef struct {
    String  p_DATA_RATE_OQ;     //"DDR" or "SDR"
    Integer p_DATA_WIDTH;       //DDR: 4, 6, 8, 10, 14; SDR: 2..8
    String  p_SERDES_MODE;      //"MASTER" or "SLAVE"
    Bit#(1) p_INIT_OQ;
    Bit#(1) p_SRVAL_OQ;
} OSERDESE2_Config;

instance DefaultValue#(OSERDESE2_Config);
    defaultValue = OSERDESE2_Config {
        p_DATA_RATE_OQ: "DDR",
        p_DATA_WIDTH:   4,
        p_SERDES_MODE:  "MASTER",
        p_INIT_OQ:      0,
        p_SRVAL_OQ:     0
    };
endinstance

(* always_enabled, always_ready *)
interface OSERDESE2_ifc;
    method Action  d(Bit#(8) x);        //x[0] to D1, transmitted first
    method Action  shiftin(Bit#(2) x);  //x[0] to SHIFTIN1, from a slave's SHIFTOUT1
    method Bit#(1) oq;
    method Bit#(2) shiftout;            //to a master's SHIFTIN
endinterface

(* always_enabled, always_ready *)
interface OSERDESE2Raw_ifc;
    method Action  d1(Bit#(1) x);
    method Action  d2(Bit#(1) x);
    method Action  d3(Bit#(1) x);
    method Action  d4(Bit#(1) x);
    method Action  d5(Bit#(1) x);
    method Action  d6(Bit#(1) x);
    method Action  d7(Bit#(1) x);
    method Action  d8(Bit#(1) x);
    method Action  shiftin1(Bit#(1) x);
    method Action  shiftin2(Bit#(1) x);
    method Bit#(1) oq;
    method Bit#(1) shiftout1;
    method Bit#(1) shiftout2;
endinterface

//rst_high is an active-high reset synchronous to clkdiv, as the primitive expects
import "BVI" OSERDESE2 =
module oserdese2_raw#(OSERDESE2_Config cfg, Clock clk, Reset rst_high)(OSERDESE2Raw_ifc);
    parameter DATA_RATE_OQ   = cfg.p_DATA_RATE_OQ;
    parameter DATA_RATE_TQ   = "SDR";
    parameter DATA_WIDTH     = cfg.p_DATA_WIDTH;
    parameter SERDES_MODE    = cfg.p_SERDES_MODE;
    parameter TRISTATE_WIDTH = 1;
    parameter INIT_OQ        = cfg.p_INIT_OQ;
    parameter SRVAL_OQ       = cfg.p_SRVAL_OQ;
    parameter TBYTE_CTL      = "FALSE";
    parameter TBYTE_SRC      = "FALSE";

    default_clock clkdiv(CLKDIV, (*unused*) clkdiv_gate);
    input_clock clk(CLK, (*unused*) clk_gate) = clk;
    default_reset rst(RST) = rst_high;

    port OCE     = Bit#(1)'(1);
    port TCE     = Bit#(1)'(0);
    port T1      = Bit#(1)'(0);
    port T2      = Bit#(1)'(0);
    port T3      = Bit#(1)'(0);
    port T4      = Bit#(1)'(0);
    port TBYTEIN = Bit#(1)'(0);

    method d1(D1) enable((*inhigh*) EN_d1) reset_by(no_reset);
    method d2(D2) enable((*inhigh*) EN_d2) reset_by(no_reset);
    method d3(D3) enable((*inhigh*) EN_d3) reset_by(no_reset);
    method d4(D4) enable((*inhigh*) EN_d4) reset_by(no_reset);
    method d5(D5) enable((*inhigh*) EN_d5) reset_by(no_reset);
    method d6(D6) enable((*inhigh*) EN_d6) reset_by(no_reset);
    method d7(D7) enable((*inhigh*) EN_d7) reset_by(no_reset);
    method d8(D8) enable((*inhigh*) EN_d8) reset_by(no_reset);
    method shiftin1(SHIFTIN1) enable((*inhigh*) EN_shiftin1) reset_by(no_reset);
    method shiftin2(SHIFTIN2) enable((*inhigh*) EN_shiftin2) reset_by(no_reset);
    method OQ        oq        clocked_by(no_clock) reset_by(no_reset);
    method SHIFTOUT1 shiftout1 clocked_by(no_clock) reset_by(no_reset);
    method SHIFTOUT2 shiftout2 clocked_by(no_clock) reset_by(no_reset);

    schedule (d1, d2, d3, d4, d5, d6, d7, d8, shiftin1, shiftin2, oq, shiftout1, shiftout2)
          CF (d1, d2, d3, d4, d5, d6, d7, d8, shiftin1, shiftin2, oq, shiftout1, shiftout2);
endmodule

//the current clock is CLKDIV and the current reset (active low) is inverted for RST
module oserdese2#(OSERDESE2_Config cfg, Clock clk)(OSERDESE2_ifc);
    let rst      <- exposeCurrentReset;
    let rst_high <- mkResetInverter(rst);
    let i_ser    <- oserdese2_raw(cfg, clk, rst_high);

    method Action d(Bit#(8) x);
        i_ser.d1(x[0]);
        i_ser.d2(x[1]);
        i_ser.d3(x[2]);
        i_ser.d4(x[3]);
        i_ser.d5(x[4]);
        i_ser.d6(x[5]);
        i_ser.d7(x[6]);
        i_ser.d8(x[7]);
    endmethod

    method Action shiftin(Bit#(2) x);
        i_ser.shiftin1(x[0]);
        i_ser.shiftin2(x[1]);
    endmethod

    method Bit#(1) oq       = i_ser.oq;
    method Bit#(2) shiftout = {i_ser.shiftout2, i_ser.shiftout1};
endmodule

endpackage
