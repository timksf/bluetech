// PL clocks of the Zynq UltraScale+ processing system, which the boot firmware has configured.
// Nothing else of the PS8 is connected.
module ps8_pl_clk (
    output wire clk_o
);
    wire [3:0] pl_clk;

    PS8 i_ps8 (
        .PLCLK (pl_clk)
    );

    BUFG_PS i_bufg (
        .I (pl_clk[0]),
        .O (clk_o)
    );
endmodule
