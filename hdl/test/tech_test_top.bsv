package tech_test_top;

import Clocks :: *;

import TechCells :: *;

//instantiates every cell once, elaborated per technology by make check
interface TestTop_ifc;
    method Bit#(4) buf_out;
    method Bit#(4) flop_out;
    method Bit#(4) sync_out;

    interface Clock clk_buf;
    interface Clock clk_inv;
    interface Clock clk_gated;
    interface Clock clk_mux;
    interface Clock clk_diff;

    interface IOBuf_ifc pad;
    interface IOBuf_ifc pad_fast;

    interface Reset rst_synced;
    method Bit#(1) oddr_q;
    method Bit#(1) iddr_rise;
    method Bit#(1) iddr_fall;
    method Bit#(1) clk_fwd;
    method Bit#(4) in_pad;
    method Bit#(4) out_pad;
    method Bit#(4) out_pad_strong;
    method Bit#(2) diff_rx;
    method Bit#(4) diff_tx_p;
    method Bit#(4) diff_tx_n;
    method Bit#(32) ram1_rdata;
    method Bit#(32) ram2_rdata_a;
    method Bit#(32) ram2_rdata_b;
endinterface

`ifdef TECH_ICSPROUT
//icsprout has no dual port SRAM macros and its sram_2p is an elaboration error, stand-in for the top
function BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) no_sram_2p();
    BRAM_PORT#(Bit#(8), Bit#(32)) p = interface BRAM_PORT;
        method Action put(Bool we, Bit#(8) a, Bit#(32) d) = noAction;
        method read = 0;
    endinterface;
    return interface BRAM_DUAL_PORT;
        interface a = p;
        interface b = p;
    endinterface;
endfunction
`endif

(* synthesize *)
module tech_test_top#(Clock clk_b, Clock clk_p, Clock clk_n, Reset rst_b, Bit#(4) din, Bool gate, Bool sel,
                      Bool we, Bit#(8) addr, Bit#(32) wdata)(TestTop_ifc);
    Clock clk <- exposeCurrentClock;

    let i_buf   <- buffer(din);
    Reg#(Bit#(4)) r_flop <- flop(4'h5);
    Sync2_ifc#(4) i_sync <- sync2_from_cc(clk_b);

    let c_buf   <- clk_buf(clk);
    let c_inv   <- clk_inv(clk);
    let i_gate  <- clk_gate;
    let i_mux   <- clk_mux2(clk, clk_b);
    let c_diff  <- clk_diff_in(clk_p, clk_n);
    let i_pad   <- io_buf;
    let i_padf  <- io_buf_drive(PAD_DRIVE_MID);

    let r_sync  <- rst_sync(rst_b);
    let i_oddr  <- oddr;
    let i_iddr  <- iddr(din[0]);
    let p_clk   <- clk_out(clk_b);
    let i_in    <- in_buf(din);
    let i_out   <- out_buf(r_flop);
    let i_outs  <- out_buf_drive(PAD_DRIVE_HIGH, r_flop);
    let i_rx    <- diff_in(din[1:0], din[3:2]);
    let i_tx    <- diff_out(din);
    BRAM_PORT#(Bit#(8), Bit#(32))      i_ram1 <- sram_1p;
`ifdef TECH_ICSPROUT
    BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) i_ram2 = no_sram_2p;
`else
    BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) i_ram2 <- sram_2p;
`endif

    (* fire_when_enabled, no_implicit_conditions *)
    rule drive;
        r_flop <= din;
        i_sync.send(din);
        i_gate.set_gate(gate);
        i_mux.select(sel);
        i_oddr.write(din[0], din[1]);
        i_ram1.put(we, addr, wdata);
        i_ram2.a.put(we, addr, wdata);
        i_ram2.b.put(False, ~addr, 0);
    endrule

    method buf_out  = i_buf;
    method flop_out = r_flop;
    method sync_out = i_sync.read;

    interface clk_buf   = c_buf;
    interface clk_inv   = c_inv;
    interface clk_gated = i_gate.clk;
    interface clk_mux   = i_mux.clk;
    interface clk_diff  = c_diff;

    interface pad      = i_pad;
    interface pad_fast = i_padf;

    interface rst_synced  = r_sync;
    method oddr_q         = i_oddr.q;
    method iddr_rise      = i_iddr.rise;
    method iddr_fall      = i_iddr.fall;
    method clk_fwd        = p_clk;
    method in_pad         = i_in;
    method out_pad        = i_out;
    method out_pad_strong = i_outs;
    method diff_rx        = i_rx;
    method diff_tx_p      = i_tx.p;
    method diff_tx_n      = i_tx.n;
    method ram1_rdata     = i_ram1.read;
    method ram2_rdata_a   = i_ram2.a.read;
    method ram2_rdata_b   = i_ram2.b.read;
endmodule

endpackage
