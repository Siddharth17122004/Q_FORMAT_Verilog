module tb_sub_signed;

    reg signed [3:0] A, B;
    wire signed [5:0] diff_dut;
    reg signed [5:0] diff_ref;

    sub_signed dut (.A(A), .B(B), .diff(diff_dut));

    initial begin
        A = 4'b0101; // 0.625
        B = 4'b0001; // 0.25

        #1;

        diff_ref = ({{2{A[3]}}, A}) + (~(B <<< 1) + 1);

        if (diff_dut !== diff_ref)
            $display("SIGNED SUB FAIL");
        else
            $display("SIGNED SUB PASS");

        $finish;
    end

endmodule
