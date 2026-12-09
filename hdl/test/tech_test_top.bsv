package tech_test_top;

import RegFile :: *;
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
    method Bit#(1) oserdes_q;
    method Bit#(1) iddr_rise;
    method Bit#(1) iddr_fall;
    method Bit#(1) clk_fwd;
    method Bit#(4) in_pad;
    (* always_ready, always_enabled *)
    method Action  pad_in(Bit#(4) v);
    method Bit#(4) pad_in_value;
    method Bit#(4) out_pad;
    method Bit#(4) out_pad_strong;
    method Bit#(1) out_pad_int;       //pad of an internal clock domain
    method Bit#(1) out_pad_clk;       //pad of a value without clock
    method Bit#(2) diff_rx;
    method Bit#(4) diff_tx_p;
    method Bit#(4) diff_tx_n;
    method Bit#(32) ram1_rdata;
    method Bit#(32) ram2_rdata_a;
    method Bit#(32) ram2_rdata_b;
    method Bit#(8) file_rdata_a;
    method Bit#(8) file_rdata_b;
endinterface

`ifdef TECH_ICSPROUT
//icsprout has no SRAM macros and its sram_1p and sram_2p are elaboration errors, stand-ins for the top
function BRAM_PORT#(Bit#(8), Bit#(32)) no_sram_1p();
    return interface BRAM_PORT;
        method Action put(Bool we, Bit#(8) a, Bit#(32) d) = noAction;
        method read = 0;
    endinterface;
endfunction

function BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) no_sram_2p();
    return interface BRAM_DUAL_PORT;
        interface a = no_sram_1p;
        interface b = no_sram_1p;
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
    Oserdes_ifc#(10) i_oser <- oserdes(clk_b);
    let i_iddr  <- iddr(din[0]);
    let p_clk   <- clk_out(clk_b);
    let i_in    <- in_buf(din);
    InPad_ifc#(4) i_in_pad <- in_pad(clk_b);
    let i_out   <- out_buf(r_flop);
    let i_outs  <- out_buf_drive(PAD_DRIVE_HIGH, r_flop);
    Reg#(Bit#(1)) r_inv <- mkRegU(clocked_by c_inv, reset_by noReset);
    let i_out_b <- out_buf(r_inv, clocked_by c_inv, reset_by noReset);
    let i_out_c <- out_buf(p_clk);
    let i_rx    <- diff_in(din[1:0], din[3:2]);
    let i_tx    <- diff_out(din);
    RegFile#(Bit#(4), Bit#(8))         i_file <- regfile;
`ifdef TECH_ICSPROUT
    BRAM_PORT#(Bit#(8), Bit#(32))      i_ram1 = no_sram_1p;
    BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) i_ram2 = no_sram_2p;
`else
    BRAM_PORT#(Bit#(8), Bit#(32))      i_ram1 <- sram_1p;
    BRAM_DUAL_PORT#(Bit#(8), Bit#(32)) i_ram2 <- sram_2p;
`endif

    (* fire_when_enabled, no_implicit_conditions *)
    rule drive;
        r_flop <= din;
        i_sync.send(din);
        i_gate.set_gate(gate);
        i_mux.select(sel);
        i_oddr.write(din[0], din[1]);
        i_oser.write({din, din, din[1:0]});
        i_ram1.put(we, addr, wdata);
        if(we) i_file.upd(addr[3:0], wdata[7:0]);
        i_ram2.a.put(we, addr, wdata);
        i_ram2.b.put(False, ~addr, 0);
    endrule

    rule drive_inv;
        r_inv <= ~r_inv;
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
    method oserdes_q    = i_oser.q;
    method iddr_rise      = i_iddr.rise;
    method iddr_fall      = i_iddr.fall;
    method clk_fwd        = p_clk;
    method in_pad         = i_in;
    method pad_in         = i_in_pad.pad;
    method pad_in_value   = i_in_pad.i;
    method out_pad        = i_out;
    method out_pad_strong = i_outs;
    method out_pad_int    = i_out_b;
    method out_pad_clk    = i_out_c;
    method diff_rx        = i_rx;
    method diff_tx_p      = i_tx.p;
    method diff_tx_n      = i_tx.n;
    method ram1_rdata     = i_ram1.read;
    method ram2_rdata_a   = i_ram2.a.read;
    method ram2_rdata_b   = i_ram2.b.read;
    method file_rdata_a   = i_file.sub(4'h3);
    method file_rdata_b   = i_file.sub(4'hc);
endmodule

endpackage
