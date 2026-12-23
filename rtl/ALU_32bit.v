`timescale 1ns/1ps

// Combinational 32-bit ALU. Shifts use B[4:0].
module ALU_32bit (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [2:0]  ALU_Sel,
    output reg  [31:0] ALU_Out,
    output wire        Zero
);
    always @(*) begin
        case (ALU_Sel)
            3'b000: ALU_Out = A + B;
            3'b001: ALU_Out = A - B;
            3'b010: ALU_Out = A & B;
            3'b011: ALU_Out = A | B;
            3'b100: ALU_Out = A ^ B;
            3'b101: ALU_Out = A << B[4:0];
            3'b110: ALU_Out = A >> B[4:0];
            default: ALU_Out = 32'b0;
        endcase
    end
    assign Zero = (ALU_Out == 32'b0);
endmodule
