// iverilog check of ihp/sg13cmos5l/rtl/regfile_latch_ihp.v against a plain array:
//   iverilog -g2012 -o tb hdl/test/regfile_latch_tb.v hdl/src/ihp/sg13cmos5l/rtl/regfile_latch_ihp.v && vvp tb
// random writes, every word compared in every cycle from its first write on, sampled just before the clock edge
// the two cells are functional models with a delay: the PDK's Verilog models need $setuphold delayed signals, which
// iverilog does not drive
`timescale 1ns/1ps

module regfile_latch_tb;
    localparam AW = 4;
    localparam DW = 12;

    reg                 clk = 0;
    reg                 we = 0;
    reg  [AW-1:0]       addr = 0;
    reg  [DW-1:0]       din = 0;
    wire [(DW<<AW)-1:0] q;

    regfile_latch_ihp #(.AW(AW), .DW(DW)) i_dut (.CLK(clk), .WE(we), .ADDR_IN(addr), .D_IN(din), .Q(q));

    reg [DW-1:0] model [0:(1<<AW)-1];
    reg [(1<<AW)-1:0] written = 0;
    integer errors = 0, checks = 0, cycle, k;

    always #5 clk = ~clk;

    initial begin
        for (cycle = 0; cycle < 4000; cycle = cycle + 1) begin
            // sample before the edge: the state the next cycle's logic would register
            #9;
            for (k = 0; k < (1 << AW); k = k + 1)
                if (written[k]) begin
                    checks = checks + 1;
                    if (q[k*DW +: DW] !== model[k]) begin
                        errors = errors + 1;
                        if (errors < 10) $display("ERROR: cycle %0d word %0d is %h, expected %h", cycle, k, q[k*DW +: DW], model[k]);
                    end
                end
            @(posedge clk);
            // the write issued in the cycle that just ended shows in this one
            if (we) begin
                model[addr] = din;
                written[addr] = 1;
            end
            #1;
            we   = ($random % 3) != 0;
            addr = $random;
            din  = $random;
        end
        if (errors == 0) $display("PASS: %0d word checks", checks);
        else             $display("FAIL: %0d errors in %0d word checks", errors, checks);
        $finish;
    end
endmodule

// clock gate: the enable passes while CLK is low
module sg13cmos5l_lgcp_1 (output GCLK, input CLK, input GATE);
    reg en;
    always @(CLK or GATE) if (!CLK) en <= #0.2 GATE;
    assign #0.3 GCLK = CLK & en;
endmodule

// latch, transparent while GATE is high
module sg13cmos5l_dlhq_1 (output reg Q, input D, input GATE);
    always @(D or GATE) if (GATE) Q <= #0.3 D;
endmodule
