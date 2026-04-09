module tb_mul_sign;

    reg signed [3:0] A, B;
    wire signed [7:0] prod_dut;
    reg signed [7:0] prod_ref;

    mul_sign dut (.A(A), .B(B), .prod(prod_dut));

    initial begin
        A = 4'b1011; // -0.625
        B = 4'b0100; // 0.5

        #1;

        prod_ref = A * B;

        if (prod_dut !== prod_ref)
            $display("SIGNED MUL FAIL");
        else
            $display("SIGNED MUL PASS");

        $finish;
    end

endmodule
