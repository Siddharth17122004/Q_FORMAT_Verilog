module tb_add_unsigned;

    reg [3:0] A, B;
    wire [4:0] sum_dut;
    reg [4:0] sum_ref;

    add_unsigned dut (.A(A), .B(B), .sum(sum_dut));

    initial begin
        A = 4'b0101; // 0.625
        B = 4'b0010; // 0.25

        #1;

        sum_ref = A + B;

        if (sum_dut !== sum_ref)
            $display("UNSIGNED ADD FAIL");
        else
            $display("UNSIGNED ADD PASS");

        $finish;
    end

endmodule
