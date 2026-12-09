// behavioural DDR input for technologies without a DDR primitive
// D is sampled on the rising edge and on the following falling edge, both samples are
// presented together after the next rising edge
module iddr_generic (input CLK, input D, output reg Q_RISE, output reg Q_FALL);
    reg r_rise, r_fall;

    always @(posedge CLK)
        r_rise <= D;

    always @(negedge CLK)
        r_fall <= D;

    always @(posedge CLK) begin
        Q_RISE <= r_rise;
        Q_FALL <= r_fall;
    end
endmodule
