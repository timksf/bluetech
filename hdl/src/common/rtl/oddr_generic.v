// behavioural DDR output for technologies without a DDR primitive
// D_RISE/D_FALL are sampled on the rising edge and driven one cycle later, D_RISE while CLK is
// high and D_FALL while it is low; each mux input only changes while it is not selected
module oddr_generic (input CLK, input D_RISE, input D_FALL, output Q);
    reg r_rise, r_fall, r_rise_neg, r_fall_pos;

    always @(posedge CLK) begin
        r_rise     <= D_RISE;
        r_fall     <= D_FALL;
        r_fall_pos <= r_fall;
    end

    always @(negedge CLK)
        r_rise_neg <= r_rise;

    assign Q = CLK ? r_rise_neg : r_fall_pos;
endmodule
