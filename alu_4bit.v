
module full_adder(
    input a, b, cin,
    output sum, cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module ripple_carry_adder(
    input [3:0] A, B,
    output [3:0] Sum,
    output Cout
);
    wire [4:0] C;
    assign C[0] = 1'b0;

    genvar i;
    generate
        for(i=0; i<4; i=i+1) begin
            full_adder FA(
                .a(A[i]),
                .b(B[i]),
                .cin(C[i]),
                .sum(Sum[i]),
                .cout(C[i+1])
            );
        end
    endgenerate

    assign Cout = C[4];
endmodule

module alu_4bit(
    input [3:0] A,
    input [3:0] B,
    input [2:0] opcode,
    output reg [3:0] result,
    output reg carry_out
);
    wire [3:0] add_sum;
    wire add_carry;

    ripple_carry_adder RCA(
        .A(A),
        .B(B),
        .Sum(add_sum),
        .Cout(add_carry)
    );

    always @(*) begin
        result = 4'b0000;
        carry_out = 1'b0;

        case(opcode)
            3'b000: begin
                result = add_sum;
                carry_out = add_carry;
            end
            3'b001: result = A - B;
            3'b010: result = A & B;
            3'b011: result = A | B;
            3'b100: result = A ^ B;
            3'b101: result = ~A;
            3'b110: result = A << 1;
            3'b111: result = A >> 1;
            default: begin
                result = 4'b0000;
                carry_out = 1'b0;
            end
        endcase
    end
endmodule
