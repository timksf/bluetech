// latch based register file from IHP standard cells: 2^AW words of DW bits, all words on Q (word i at Q[i*DW +: DW])
// a write (WE, ADDR_IN, D_IN in cycle n) puts D_IN into flops at the next clock edge, and the clock gate of the
// addressed word opens its latches while CLK is high in cycle n + 1. The gate's enable is taken while CLK is low,
// the latches close half a cycle before the data flops can change again.
// sg13cmos5l cells, the other IHP process has its own copy in its rtl folder. The cells are instances, so synthesis
// keeps the structure:
// <instance>.g_word[i].i_gate and <instance>.g_word[i].g_bit[j].i_latch
module regfile_latch_ihp #(parameter AW = 5, parameter DW = 32) (
    input CLK,
    input WE,
    input [AW-1:0] ADDR_IN,
    input [DW-1:0] D_IN,
    output [(DW<<AW)-1:0] Q
);
    reg [DW-1:0] wdata;

    always @(posedge CLK)
        if (WE) wdata <= D_IN;

    genvar i, j;
    generate
        for (i = 0; i < (1 << AW); i = i + 1) begin : g_word
            wire sel = WE && ADDR_IN == i;
            wire wclk;
            sg13cmos5l_lgcp_1 i_gate (.GCLK(wclk), .CLK(CLK), .GATE(sel));
            for (j = 0; j < DW; j = j + 1) begin : g_bit
                sg13cmos5l_dlhq_1 i_latch (.Q(Q[i*DW+j]), .D(wdata[j]), .GATE(wclk));
            end
        end
    endgenerate
endmodule
