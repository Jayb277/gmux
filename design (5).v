module mux2to1(
    input D0, D1,
    input S,
    output Y
);

assign Y = S ? D1 : D0;

endmodule
module or_using_mux(
    input A, B,
    output Y
);

mux2to1 M1 (
    .D0(B),
    .D1(1'b1),
    .S(A),
    .Y(Y)
);

endmodule