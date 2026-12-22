// 8-bit ALU - combinational RTL
// Operations selected by alu_sel:
// 000 ADD, 001 SUB, 010 AND, 011 OR,
// 100 XOR, 101 NOT A, 110 Shift-left A, 111 Shift-right A
//
// carry_out meaning:
// ADD: carry bit
// SUB: borrow bit (1 means A < B)
// SHIFT: bit shifted out
// Other logical operations: 0

module alu_8bit (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire [2:0] alu_sel,
    output reg  [7:0] result,
    output reg        carry_out,
    output wire       zero
);

    reg [8:0] temp;

    always @* begin
        result    = 8'b00000000;
        carry_out = 1'b0;
        temp      = 9'b000000000;

        case (alu_sel)
            3'b000: begin // ADD
                temp      = {1'b0, A} + {1'b0, B};
                result    = temp[7:0];
                carry_out = temp[8];
            end

            3'b001: begin // SUB
                temp      = {1'b0, A} - {1'b0, B};
                result    = temp[7:0];
                carry_out = temp[8]; // borrow flag
            end

            3'b010: result = A & B;       // AND
            3'b011: result = A | B;       // OR
            3'b100: result = A ^ B;       // XOR
            3'b101: result = ~A;          // NOT A

            3'b110: begin                 // Logical shift left
                result    = A << 1;
                carry_out = A[7];
            end

            3'b111: begin                 // Logical shift right
                result    = A >> 1;
                carry_out = A[0];
            end

            default: begin
                result    = 8'b00000000;
                carry_out = 1'b0;
            end
        endcase
    end

    assign zero = (result == 8'b00000000);

endmodule
