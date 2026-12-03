module prior_encoder_test(
    input wire [15:0] SW,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

wire [3:0] encoder_out;
wire valid;

priority_encoder_generic #(.N(16)) encoder (
    .w(SW),
    .z(valid),
    .y(encoder_out)
);

hex2sseg converter (
    .hex(encoder_out),
    .sseg(sseg)
);

assign AN = 8'b11111110;
assign DP = 1'b1;

endmodule