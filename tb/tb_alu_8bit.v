`timescale 1ns/1ps

module tb_alu_8bit;

    reg [7:0] A, B;
    reg [2:0] alu_sel;

    wire [7:0] result;
    wire carry_out;
    wire zero;

    integer errors = 0;

    alu_8bit uut (
        .A(A),
        .B(B),
        .alu_sel(alu_sel),
        .result(result),
        .carry_out(carry_out),
        .zero(zero)
    );

    task check;
        input [7:0] expected_result;
        input expected_carry;
        input expected_zero;
        begin
            #10;
            if (result !== expected_result ||
                carry_out !== expected_carry ||
                zero !== expected_zero) begin
                $display("FAIL: A=%h B=%h SEL=%b RESULT=%h CARRY=%b ZERO=%b",
                         A, B, alu_sel, result, carry_out, zero);
                errors = errors + 1;
            end else begin
                $display("PASS: SEL=%b RESULT=%h CARRY=%b ZERO=%b",
                         alu_sel, result, carry_out, zero);
            end
        end
    endtask

    initial begin
        $dumpfile("results/alu_8bit.vcd");
        $dumpvars(0, tb_alu_8bit);

        A=8'hF0; B=8'h30; alu_sel=3'b000;
        check(8'h20, 1'b1, 1'b0);

        A=8'h03; B=8'h0A; alu_sel=3'b001;
        check(8'hF9, 1'b1, 1'b0);

        A=8'hF0; B=8'h0F; alu_sel=3'b010;
        check(8'h00, 1'b0, 1'b1);

        A=8'hF0; B=8'h0F; alu_sel=3'b011;
        check(8'hFF, 1'b0, 1'b0);

        A=8'hAA; B=8'hFF; alu_sel=3'b100;
        check(8'h55, 1'b0, 1'b0);

        A=8'hAA; B=8'h00; alu_sel=3'b101;
        check(8'h55, 1'b0, 1'b0);

        A=8'h81; B=8'h00; alu_sel=3'b110;
        check(8'h02, 1'b1, 1'b0);

        A=8'h81; B=8'h00; alu_sel=3'b111;
        check(8'h40, 1'b1, 1'b0);

        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule
