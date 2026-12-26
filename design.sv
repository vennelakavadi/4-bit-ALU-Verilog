
module ALU (
    input [7:0] A,
    input [7:0] B,
    input [2:0] opcode,
    output reg [7:0] result,
    output zero,
    output reg carry,
    output reg overflow
);

reg [8:0] temp;

always @(*) begin
    result = 0;
    carry = 0;
    overflow = 0;
    temp = 0;

    case (opcode)

        3'b000: begin
            temp = {1'b0,A} + {1'b0,B};
            result = temp[7:0];
            carry = temp[8];
            overflow = (~(A[7]^B[7])) &
                       (result[7]^A[7]);
        end

        3'b001: begin
            result = A + (~B) + 8'd1;
            overflow = (A[7]^B[7]) &
                       (result[7]^A[7]);
        end

        3'b010: result = A & B;

        3'b011: result = A | B;

        3'b100: result = A ^ B;

        3'b101: result = ~(A ^ B);

        3'b110: result = A << 1;

        3'b111: result = A >> 1;

        default: result = 0;

    endcase
end

assign zero = (result == 0);

endmodule
