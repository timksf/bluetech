package testbench;

import Clocks :: *;

import TechCells :: *;

//behavioural checks of the generic cells in bluesim, prints ERROR on failure
module testbench(Empty);
    Reg#(UInt#(16)) r_cycle <- mkReg(0);
    Reg#(Bit#(4))   r_cnt   <- mkReg(0);

    let i_buf <- buffer(r_cnt);
    Reg#(Bit#(4)) r_flop <- flop(4'h5);

    //slow destination domain for the synchronizer
    Clock slow_clk <- mkAbsoluteClock(3, 14);
    Reset slow_rst <- mkInitialReset(2, clocked_by slow_clk);
    Sync2_ifc#(4) i_sync <- sync2_from_cc(slow_clk);
    Reg#(UInt#(8)) r_slow_cycle <- mkReg(0, clocked_by slow_clk, reset_by slow_rst);

    let i_gate <- clk_gate;
    //async reset, the gated clock does not tick while reset is applied
    Reg#(UInt#(16)) r_gated_edges <- mkRegA(0, clocked_by i_gate.clk);

    //rst_sync, the counter in the synchronized domain is cleared by an assert at cycle 20
    Clock clk <- exposeCurrentClock;
    MakeResetIfc i_rst_src <- mkReset(0, False, clk);
    Reset synced_rst <- rst_sync(i_rst_src.new_rst);
    Reg#(UInt#(8)) r_rst_cnt <- mkReg(0, reset_by synced_rst);

    BRAM_PORT#(Bit#(4), Bit#(8))      i_ram1 <- sram_1p;
    BRAM_DUAL_PORT#(Bit#(4), Bit#(8)) i_ram2 <- sram_2p;

    let i_in   <- in_buf(r_cnt);
    let i_out  <- out_buf(r_cnt);
    InPad_ifc#(4) i_in_pad <- in_pad(clk);
    let i_rx   <- diff_in(r_cnt, ~r_cnt);
    let i_tx   <- diff_out(r_cnt);

    rule count;
        r_cycle <= r_cycle + 1;
        r_cnt   <= r_cnt + 1;
    endrule

    rule count_gated;
        r_gated_edges <= r_gated_edges + 1;
    endrule

    rule check_buf;
        if(i_buf != r_cnt) $display("ERROR: buffer %h != %h", i_buf, r_cnt);
    endrule

    rule check_flop;
        if(r_cycle == 0 && r_flop != 4'h5) $display("ERROR: flop reset value %h", r_flop);
        if(r_cycle == 1) r_flop <= 4'h9;
        if(r_cycle == 2 && r_flop != 4'h9) $display("ERROR: flop write %h", r_flop);
    endrule

    rule send_sync;
        i_sync.send(4'hA);
    endrule

    rule check_sync;
        r_slow_cycle <= r_slow_cycle + 1;
        if(r_slow_cycle == 6 && i_sync.read != 4'hA) $display("ERROR: sync2 read %h", i_sync.read);
    endrule

    rule count_rst;
        r_rst_cnt <= r_rst_cnt + 1;
    endrule

    rule assert_rst(r_cycle == 20);
        i_rst_src.assertReset;
    endrule

    rule check_rst(r_cycle == 19 || r_cycle == 23);
        if(r_cycle == 19 && r_rst_cnt < 10) $display("ERROR: rst_sync domain not counting, count %0d", r_rst_cnt);
        if(r_cycle == 23 && r_rst_cnt > 3)  $display("ERROR: rst_sync did not clear, count %0d", r_rst_cnt);
    endrule

    rule drive_in_pad;
        i_in_pad.pad(r_cnt);
    endrule

    rule check_pads;
        if(i_in_pad.i != r_cnt) $display("ERROR: in_pad %h != %h", i_in_pad.i, r_cnt);
        if(i_in != r_cnt || i_out != r_cnt || i_rx != r_cnt)
            $display("ERROR: in_buf/out_buf/diff_in %h %h %h != %h", i_in, i_out, i_rx, r_cnt);
        if(i_tx.p != r_cnt || i_tx.n != ~r_cnt)
            $display("ERROR: diff_out %h %h for %h", i_tx.p, i_tx.n, r_cnt);
    endrule

    //sram: write 1 and 2, read 1 back; a write returns the written data
    rule ram_put(r_cycle >= 1 && r_cycle <= 3);
        case(r_cycle)
            1: begin i_ram1.put(True, 1, 8'h11); i_ram2.a.put(True, 3, 8'h33); end
            2: begin i_ram1.put(True, 2, 8'h22); end
            3: begin i_ram1.put(False, 1, 0);    i_ram2.b.put(False, 3, 0); end
        endcase
    endrule

    rule ram_check(r_cycle == 2 || r_cycle == 4);
        if(r_cycle == 2 && i_ram1.read != 8'h11) $display("ERROR: sram_1p write data %h", i_ram1.read);
        if(r_cycle == 4 && i_ram1.read != 8'h11) $display("ERROR: sram_1p read %h", i_ram1.read);
        if(r_cycle == 4 && i_ram2.b.read != 8'h33) $display("ERROR: sram_2p read %h", i_ram2.b.read);
    endrule

    rule gate_control;
        if(r_cycle == 10) i_gate.set_gate(False);
        if(r_cycle == 30) i_gate.set_gate(True);
    endrule

    rule finish(r_cycle == 40);
        //20 cycles gated off, allow one cycle of slack at either edge
        if(r_gated_edges < 17 || r_gated_edges > 22)
            $display("ERROR: clk_gate counted %0d edges in 40 cycles", r_gated_edges);
        $display("PASS: %s cells, gated edges %0d", tech_name, r_gated_edges);
        $finish;
    endrule
endmodule

endpackage
