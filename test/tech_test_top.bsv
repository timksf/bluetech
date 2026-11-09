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
endinterface

(* synthesize *)
module tech_test_top#(Clock clk_b, Clock clk_p, Clock clk_n, Bit#(4) din, Bool gate, Bool sel)(TestTop_ifc);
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

    (* fire_when_enabled, no_implicit_conditions *)
    rule drive;
        r_flop <= din;
        i_sync.send(din);
        i_gate.set_gate(gate);
        i_mux.select(sel);
    endrule

    method buf_out  = i_buf;
    method flop_out = r_flop;
    method sync_out = i_sync.read;

    interface clk_buf   = c_buf;
    interface clk_inv   = c_inv;
    interface clk_gated = i_gate.clk;
    interface clk_mux   = i_mux.clk;
    interface clk_diff  = c_diff;

    interface pad = i_pad;
endmodule

endpackage
