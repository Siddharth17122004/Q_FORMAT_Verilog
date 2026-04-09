module tb_mul_unsign;

    reg [3:0] A, B;
    wire [7:0] prod_dut;
    reg [7:0] prod_ref;

    mul_unsign dut (.A(A), .B(B), .prod(prod_dut));

    initial begin
        A = 4'b0101;
        B = 4'b0100;

        #1;

        prod_ref = A * B;

        if (prod_dut !== prod_ref)
            $display("UNSIGNED MUL FAIL");
        else
            $display("UNSIGNED MUL PASS");

        $finish;
    end

endmodule
