module sub_unsigned (
    input  [3:0] A,
    input  [3:0] B,
    output [5:0] diff
);

    wire [5:0] A_ext = {2'b00, A};
    wire [5:0] B_ext = {2'b00, B};

    assign diff = A_ext + (~B_ext + 1);

endmodule
