module mul_unsign (
    input  [3:0] A,
    input  [3:0] B,
    output [7:0] prod
);

    assign prod = A * B;

endmodule
