`timescale 1ns / 1ps

module simple_calc_first_sseg(
    input wire [15:0] SW,
    output wire [6:0] sseg,
    output wire [7:0] AN,
    output wire DP,
    output wire [15:14] LED
);

    wire [11:0] bcd_result;
    wire [3:0] selected_num;
    wire negative;

    // Simple calculator from Lab 2
    simple_calc calculator (
        .x(SW[3:0]),
        .y(SW[7:4]),
        .op_sel(SW[15:14]),
        .result(bcd_result),
        .negative(negative),
        .carry_out(LED[14]),
        .overflow(LED[15])
    );

    // Select one BCD digit
    mux_4x1_nbit #(.N(4)) digit_mux (
        .w0(bcd_result[3:0]),
        .w1(bcd_result[7:4]),
        .w2(bcd_result[11:8]),
        .w3(4'b0000),
        .s(SW[9:8]),
        .f(selected_num)
    );

    // Seven-segment display driver
    first_sseg_driver driver (
        .active_digit({1'b1, SW[9:8]}),
        .num(selected_num),
        .DP_ctrl(1'b0),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

endmodule