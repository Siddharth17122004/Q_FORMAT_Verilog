module sub_signed (
    input  signed [3:0] A,
    input  signed [3:0] B,
    output signed [5:0] diff
);

    wire signed [5:0] A_ext;
    wire signed [5:0] B_aligned;

    assign A_ext     = {{2{A[3]}}, A};
    assign B_aligned = B <<< 1;

    assign diff = A_ext + (~B_aligned + 1);

endmodule
