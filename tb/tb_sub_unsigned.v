module tb_sub_unsigned;

    reg [3:0] A, B;
    wire [5:0] diff_dut;
    reg [5:0] diff_ref;

    sub_unsigned dut (.A(A), .B(B), .diff(diff_dut));

    initial begin
        A = 4'b0101;
        B = 4'b0010;

        #1;

        diff_ref = ({2'b00, A}) + (~({2'b00, B}) + 1);

        if (diff_dut !== diff_ref)
            $display("UNSIGNED SUB FAIL");
        else
            $display("UNSIGNED SUB PASS");

        $finish;
    end

endmodule
