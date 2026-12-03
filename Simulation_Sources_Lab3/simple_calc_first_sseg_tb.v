`timescale 1ns / 1ps

module simple_calc_first_sseg_tb;

    reg [15:0] SW;

    wire [6:0] sseg;
    wire [7:0] AN;
    wire DP;
    wire [15:14] LED;

    reg [3:0] expected_digit;
    reg [6:0] expected_sseg;
    reg [7:0] expected_AN;

    integer i;
    integer tests = 0;
    integer errors = 0;

    simple_calc_first_sseg uut (
        .SW(SW),
        .sseg(sseg),
        .AN(AN),
        .DP(DP),
        .LED(LED)
    );

    task check;
        input [3:0] x;
        input [3:0] y;
        input [1:0] op;
        input [11:0] expected_bcd;
        input expected_carry;
        input expected_overflow;

        begin

            SW = 16'b0;
            SW[3:0] = x;
            SW[7:4] = y;
            SW[15:14] = op;

            // Check all four selectable digits
            for (i = 0; i < 4; i = i + 1) begin

                SW[9:8] = i;

                case (i)
                    0: expected_digit = expected_bcd[3:0];
                    1: expected_digit = expected_bcd[7:4];
                    2: expected_digit = expected_bcd[11:8];
                    3: expected_digit = 4'd0;
                endcase

                case (expected_digit)
                    0: expected_sseg = 7'b1000000;
                    1: expected_sseg = 7'b1111001;
                    2: expected_sseg = 7'b0100100;
                    3: expected_sseg = 7'b0110000;
                    4: expected_sseg = 7'b0011001;
                    5: expected_sseg = 7'b0010010;
                    6: expected_sseg = 7'b0000010;
                    7: expected_sseg = 7'b1111000;
                    8: expected_sseg = 7'b0000000;
                    9: expected_sseg = 7'b0010000;
                endcase

                expected_AN = ~(8'b00010000 << i);

                #10;

                tests = tests + 1;

                if (sseg !== expected_sseg ||
                    AN !== expected_AN ||
                    DP !== 1'b1 ||
                    LED[14] !== expected_carry ||
                    LED[15] !== expected_overflow ||
                    uut.bcd_result !== expected_bcd) begin

                    errors = errors + 1;

                    $display("FAIL: Test %0d, X=%d Y=%d OP=%b Digit=%d",
                             tests, x, y, op, i + 4);

                end
                else begin

                    $display("PASS: Test %0d, X=%d Y=%d OP=%b Digit=%d",
                             tests, x, y, op, i + 4);

                end
            end
        end
    endtask

    initial begin

        // Addition
        check(4'd5, 4'd3, 2'b00, 12'h008, 1'b0, 1'b1);
        check(4'd15, 4'd15, 2'b00, 12'h030, 1'b1, 1'b0);
        check(4'd0, 4'd0, 2'b00, 12'h000, 1'b0, 1'b0);

        // Subtraction
        check(4'd7, 4'd2, 2'b01, 12'h005, 1'b1, 1'b0);
        check(4'd9, 4'd3, 2'b01, 12'h006, 1'b1, 1'b1);

        // Multiplication
        check(4'd15, 4'd15, 2'b10, 12'h225, 1'b1, 1'b0);
        check(4'd12, 4'd11, 2'b11, 12'h132, 1'b1, 1'b0);
        check(4'd0, 4'd0, 2'b10, 12'h000, 1'b0, 1'b0);

        // Final results
        $display("----------------------------");
        $display("Total tests  = %0d", tests);
        $display("Tests passed = %0d", tests - errors);
        $display("Total errors = %0d", errors);
        $display("----------------------------");

        $finish;

    end

endmodule