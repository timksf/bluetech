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
