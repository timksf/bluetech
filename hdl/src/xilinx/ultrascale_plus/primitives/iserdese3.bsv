package iserdese3;

import Clocks :: *;

//UltraScale+ input deserializer, DDR 1:8 without FIFO, fed by an IDELAYE3. CLK and CLK_B both connect to clk_ser, CLK_B
//is inverted with IS_CLK_B_INVERTED. The current clock is CLKDIV, a BUFGCE_DIV dividing the same source by four.
(* always_ready *)
interface ISERDESE3_Ddr8_ifc;
    (* always_enabled *)
    method Action  d(Bit#(1) b);        //from IDELAYE3 DATAOUT
    method Bit#(8) q;                   //q[0] is the earliest bit
endinterface

//rst_high is an active-high reset synchronous to clkdiv, as the primitive expects
import "BVI" ISERDESE3 =
module iserdese3_ddr8_raw#(Clock clk_ser, Reset rst_high)(ISERDESE3_Ddr8_ifc);
    parameter DATA_WIDTH        = 8;
    parameter FIFO_ENABLE       = "FALSE";
    parameter FIFO_SYNC_MODE    = "FALSE";
    parameter IS_CLK_B_INVERTED = 1'b1;
    parameter SIM_DEVICE        = "ULTRASCALE_PLUS";

    default_clock clkdiv(CLKDIV, (*unused*) clkdiv_gate);
    input_clock clk(CLK, (*unused*) clk_gate)      = clk_ser;
    input_clock clk_b(CLK_B, (*unused*) clk_b_gate) = clk_ser;
    default_reset rst(RST) = rst_high;

    port FIFO_RD_CLK = Bit#(1)'(0);
    port FIFO_RD_EN  = Bit#(1)'(0);

    method d(D) enable((*inhigh*) EN_d) reset_by(no_reset);
    method Q q reset_by(no_reset);

    schedule (d, q) CF (d, q);
endmodule

//the current clock is CLKDIV and the current reset (active low) is inverted for RST
module iserdese3_ddr8#(Clock clk_ser)(ISERDESE3_Ddr8_ifc);
    let rst      <- exposeCurrentReset;
    let rst_high <- mkResetInverter(rst);
    let i_ser    <- iserdese3_ddr8_raw(clk_ser, rst_high);
    return i_ser;
endmodule

endpackage
