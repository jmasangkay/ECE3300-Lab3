`timescale 1ns / 1ps

module first_sseg_driver_test_tb;

    reg [2:0] SW;
    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;

    reg [6:0] expected_sseg;
    reg [7:0] expected_AN;

    integer i;
    integer errors = 0;
    integer tests = 0;

    first_sseg_driver_test uut (
        .SW(SW),
        .sseg(sseg),
        .AN(AN),
        .DP(DP)
    );

    initial begin

        // Test all eight switch combinations
        for (i = 0; i < 8; i = i + 1) begin

            SW = i;

            expected_AN = ~(8'b00000001 << i);

            case (i)
                0: expected_sseg = 7'b1000000;
                1: expected_sseg = 7'b1111001;
                2: expected_sseg = 7'b0100100;
                3: expected_sseg = 7'b0110000;
                4: expected_sseg = 7'b0011001;
                5: expected_sseg = 7'b0010010;
                6: expected_sseg = 7'b0000010;
                7: expected_sseg = 7'b1111000;
            endcase

            #10;

            tests = tests + 1;

            if (sseg !== expected_sseg ||
                AN !== expected_AN ||
                DP !== 1'b1) begin

                errors = errors + 1;

                $display("FAIL: Test %0d, SW = %b",
                         tests, SW);

            end
            else begin

                $display("PASS: Test %0d, SW = %b",
                         tests, SW);

            end
        end

        // Display final results
        $display("----------------------------");
        $display("Total tests  = %0d", tests);
        $display("Tests passed = %0d", tests - errors);
        $display("Total errors = %0d", errors);
        $display("----------------------------");

        $finish;

    end

endmodule