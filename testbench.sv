
module tb;

reg [7:0] A, B;
reg [2:0] opcode;

wire [7:0] result;
wire zero, carry, overflow;

ALU uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .zero(zero),
    .carry(carry),
    .overflow(overflow)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, tb);

    A = 8'd10;
    B = 8'd5;

    opcode = 3'b000; #10;
    opcode = 3'b001; #10;
    opcode = 3'b010; #10;
    opcode = 3'b011; #10;
    opcode = 3'b100; #10;
    opcode = 3'b101; #10;
    opcode = 3'b110; #10;
    opcode = 3'b111; #10;

    A = 8'd0;
    B = 8'd0;
    opcode = 3'b000; #10;

    $finish;
end

endmodule
