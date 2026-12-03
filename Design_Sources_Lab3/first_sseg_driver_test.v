`timescale 1ns / 1ps

module first_sseg_driver_test(
    input wire [2:0] SW,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP
);

    first_sseg_driver driver (
        .active_digit(SW),
        .num({1'b0, SW}),
        .DP_ctrl(1'b0),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule