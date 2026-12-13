// passes a clock from a clock gate cell through and adds the gate bsc needs: GATE_OUT = GATE & CLK_GATE.
// GATE is the registered enable of the cell, CLK_GATE the gate of the clock the cell gates; CLK is not used.
module clock_add_gate (input wire CLK, input wire CLK_GATE, input wire GATE, input wire GCLK_IN, output wire GCLK, output wire GATE_OUT);
    assign GCLK     = GCLK_IN;
    assign GATE_OUT = GATE & CLK_GATE;
endmodule
