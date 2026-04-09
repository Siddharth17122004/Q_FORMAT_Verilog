module tb_add_signed;

    reg signed [3:0] A, B;
    wire signed [5:0] sum_dut;
    reg signed [5:0] sum_ref;

    add_signed dut (.A(A), .B(B), .sum(sum_dut));

    initial begin
        A = 4'b0101; // 0.625
        B = 4'b0011; // 0.75

        #1;

        sum_ref = ({{2{A[3]}}, A}) + (B <<< 1);

        if (sum_dut !== sum_ref)
            $display("SIGNED ADD FAIL");
        else
            $display("SIGNED ADD PASS");

        $finish;
    end

endmodule
