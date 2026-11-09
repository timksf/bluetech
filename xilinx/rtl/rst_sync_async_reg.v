// reset synchronizer like bsc's SyncResetA with two stages, with ASYNC_REG on the flops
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

module rst_sync_async_reg (input CLK, input IN_RST, output OUT_RST);
    (* ASYNC_REG = "TRUE" *) reg [1:0] r_sync;

    assign OUT_RST = r_sync[1];

    always @(posedge CLK or `BSV_RESET_EDGE IN_RST)
        if (IN_RST == `BSV_RESET_VALUE) r_sync <= `BSV_ASSIGNMENT_DELAY {2{`BSV_RESET_VALUE}};
        else                            r_sync <= `BSV_ASSIGNMENT_DELAY {r_sync[0], ~`BSV_RESET_VALUE};

`ifdef BSV_NO_INITIAL_BLOCKS
`else
    initial r_sync = {2{~`BSV_RESET_VALUE}};
`endif
endmodule
