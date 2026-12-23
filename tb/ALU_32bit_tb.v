`timescale 1ns/1ps

module ALU_32bit_tb;
    reg [31:0] A, B;
    reg [2:0] ALU_Sel;
    wire [31:0] ALU_Out;
    wire Zero;
    integer checks = 0;

    ALU_32bit dut (
        .A(A), .B(B), .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out), .Zero(Zero)
    );

    task check;
        input [2:0] opcode;
        input [31:0] a_value, b_value, expected;
        begin
            A = a_value;
            B = b_value;
            ALU_Sel = opcode;
            #10;
            checks = checks + 1;
            if (ALU_Out !== expected || Zero !== (expected == 32'b0))
                $fatal(1, "FAIL op=%b A=%h B=%h expected=%h actual=%h zero=%b",
                       opcode, A, B, expected, ALU_Out, Zero);
            $display("PASS op=%b A=%h B=%h result=%h Zero=%b",
                     opcode, A, B, ALU_Out, Zero);
        end
    endtask

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, ALU_32bit_tb);

        check(3'b000, 32'd20, 32'd15, 32'd35);
        check(3'b000, 32'hffffffff, 32'd1, 32'd0); // wraparound
        check(3'b001, 32'd20, 32'd15, 32'd5);
        check(3'b001, 32'd3, 32'd3, 32'd0);       // zero flag
        check(3'b001, 32'd0, 32'd1, 32'hffffffff); // underflow wraps
        check(3'b010, 32'hf0f0f0f0, 32'h0ff00ff0, 32'h00f000f0);
        check(3'b011, 32'hf0f0f0f0, 32'h0f0f0f0f, 32'hffffffff);
        check(3'b100, 32'h12345678, 32'h12345678, 32'd0);
        check(3'b100, 32'haaaa5555, 32'hffff0000, 32'h55555555);
        check(3'b101, 32'd3, 32'd4, 32'd48);
        check(3'b101, 32'd1, 32'd31, 32'h80000000);
        check(3'b101, 32'h12345678, 32'd32, 32'h12345678); // shift count masked
        check(3'b110, 32'h80000000, 32'd31, 32'd1); // logical right
        check(3'b110, 32'h80000000, 32'd1, 32'h40000000);
        check(3'b110, 32'd1, 32'd1, 32'd0);
        check(3'b111, 32'hffffffff, 32'hffffffff, 32'd0);

        $display("ALL TESTS PASSED (%0d checks)", checks);
        $finish;
    end
endmodule
