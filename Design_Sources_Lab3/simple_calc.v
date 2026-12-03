module simple_calc(
    input  [3:0] x,
    input  [3:0] y,
    input  [1:0] op_sel,

    output [11:0] result,
    output        negative,
    output        carry_out,
    output        overflow
);

    wire [3:0] sum;
    wire [7:0] product;

    reg  [7:0] binary_result;
    reg        negative_reg;


    // ------------------------------------------------
    // ADD / SUBTRACT
    //
    // op_sel[0] = 0 -> add
    // op_sel[0] = 1 -> subtract
    // ------------------------------------------------
    adder_subtractor #(.n(4)) ADD_SUB (
        .x(x),
        .y(y),
        .add_n(op_sel[0]),
        .s(sum),
        .c_out(carry_out),
        .overflow(overflow)
    );


    // ------------------------------------------------
    // MULTIPLIER
    // ------------------------------------------------
    csa_multiplier MULT (
        .m(x),
        .q(y),
        .p(product)
    );


    // ------------------------------------------------
    // SELECT RESULT
    //
    // 00 = add
    // 01 = subtract
    // 10 = multiply
    // 11 = multiply
    // ------------------------------------------------
    always @(*) begin

        binary_result = 8'd0;
        negative_reg  = 1'b0;

        case (op_sel)

            // ADD
            2'b00: begin
                binary_result = {3'b000, carry_out, sum};
                negative_reg  = 1'b0;
            end


            // SUBTRACT
            2'b01: begin

                if (x >= y) begin

                    binary_result = {4'b0000, sum};
                    negative_reg  = 1'b0;

                end
                else begin

                    // sum is negative in 2's complement.
                    // Convert it to its positive magnitude.
                    binary_result = {4'b0000, ((~sum) + 4'b0001)};
                    negative_reg  = 1'b1;

                end

            end


            // MULTIPLY
            default: begin
                binary_result = product;
                negative_reg  = 1'b0;
            end

        endcase

    end


    // ------------------------------------------------
    // BINARY TO BCD CONVERTER FROM PART 1
    // ------------------------------------------------
    bin2bcd BCD_CONVERTER (
        .bin(binary_result),
        .bcd(result)
    );


    assign negative = negative_reg;


endmodule