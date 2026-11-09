// two flop synchronizer like bsc's SyncBit, WIDTH bits wide, with ASYNC_REG on the destination
// flops so Vivado places them together and treats them as a synchronizer
`ifdef BSV_ASSIGNMENT_DELAY
`else
  `define BSV_ASSIGNMENT_DELAY
`endif
`ifdef BSV_POSITIVE_RESET
  `define BSV_RESET_VALUE 1'b1
  `define BSV_RESET_EDGE posedge
`else
  `define BSV_RESET_VALUE 1'b0
  `define BSV_RESET_EDGE negedge
`endif

module sync2_async_reg #(parameter WIDTH = 1) (
    input              S_CLK,
    input              S_RST,
    input              S_EN,
    input  [WIDTH-1:0] S_D,
    input              D_CLK,
    output [WIDTH-1:0] D_Q
);
    reg [WIDTH-1:0] s_reg;
    (* ASYNC_REG = "TRUE" *) reg [WIDTH-1:0] d_reg1;
    (* ASYNC_REG = "TRUE" *) reg [WIDTH-1:0] d_reg2;

    assign D_Q = d_reg2;

    always @(posedge S_CLK or `BSV_RESET_EDGE S_RST)
        if (S_RST == `BSV_RESET_VALUE) s_reg <= `BSV_ASSIGNMENT_DELAY {WIDTH{1'b0}};
        else if (S_EN)                 s_reg <= `BSV_ASSIGNMENT_DELAY S_D;

    always @(posedge D_CLK or `BSV_RESET_EDGE S_RST)
        if (S_RST == `BSV_RESET_VALUE) begin
            d_reg1 <= `BSV_ASSIGNMENT_DELAY {WIDTH{1'b0}};
            d_reg2 <= `BSV_ASSIGNMENT_DELAY {WIDTH{1'b0}};
        end else begin
            d_reg1 <= `BSV_ASSIGNMENT_DELAY s_reg;
            d_reg2 <= `BSV_ASSIGNMENT_DELAY d_reg1;
        end

`ifdef BSV_NO_INITIAL_BLOCKS
`else
    initial begin
        s_reg  = {WIDTH{1'b0}};
        d_reg1 = {WIDTH{1'b0}};
        d_reg2 = {WIDTH{1'b0}};
    end
`endif
endmodule
