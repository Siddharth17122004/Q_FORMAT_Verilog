module mul_sign (
    input  signed [3:0] A,
    input  signed [3:0] B,
    output signed [7:0] prod
);

    assign prod = A * B;

endmodule
