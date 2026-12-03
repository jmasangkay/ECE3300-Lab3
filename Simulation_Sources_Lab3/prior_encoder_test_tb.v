`timescale 1ns / 1ps

module prior_encoder_test_tb;

    reg [15:0] SW;
    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    integer i;
    integer errors = 0;
    reg [6:0] expected_sseg;

    prior_encoder_test DUT (
        .SW(SW),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    task check;
        input [15:0] switches;
        input [3:0] expected_hex;

        begin
            SW = switches;

            case (expected_hex)
                0:  expected_sseg = 7'b1000000;
                1:  expected_sseg = 7'b1111001;
                2:  expected_sseg = 7'b0100100;
                3:  expected_sseg = 7'b0110000;
                4:  expected_sseg = 7'b0011001;
                5:  expected_sseg = 7'b0010010;
                6:  expected_sseg = 7'b0000010;
                7:  expected_sseg = 7'b1111000;
                8:  expected_sseg = 7'b0000000;
                9:  expected_sseg = 7'b0010000;
                10: expected_sseg = 7'b0001000;
                11: expected_sseg = 7'b0000011;
                12: expected_sseg = 7'b1000110;
                13: expected_sseg = 7'b0100001;
                14: expected_sseg = 7'b0000110;
                15: expected_sseg = 7'b0001110;
            endcase

            #10;

            if (sseg !== expected_sseg ||
                AN !== 8'b11111110 ||
                DP !== 1'b1) begin

                errors = errors + 1;
                $display("FAIL: SW = %h, Expected = %h",
                         SW, expected_hex);

            end
            else begin

                $display("PASS: SW = %h, Expected = %h",
                         SW, expected_hex);

            end
        end
    endtask

    initial begin

        // Test each individual switch
        for (i = 0; i < 16; i = i + 1) begin
            check(16'b1 << i, i);
        end

        // Test multiple active switches
        check(16'h0009, 4'd3);
        check(16'h0024, 4'd5);
        check(16'h0404, 4'd10);
        check(16'h1100, 4'd12);
        check(16'h8001, 4'd15);
        check(16'hFFFF, 4'd15);

        $display("Total errors = %0d", errors);

        $finish;

    end

endmodule