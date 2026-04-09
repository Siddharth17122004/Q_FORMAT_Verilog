module add_signed (
    input  signed [3:0] A, // Q1.3
    input  signed [3:0] B, // Q2.2
    output signed [5:0] sum
);

    wire signed [5:0] A_ext;
    wire signed [5:0] B_aligned;

    assign A_ext     = {{2{A[3]}}, A};
    assign B_aligned = B <<< 1;

    assign sum = A_ext + B_aligned;

endmodule
