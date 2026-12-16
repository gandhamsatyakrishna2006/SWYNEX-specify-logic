module logic_design (
    input reset,
    input enable,
    input input_a,
    input input_b,
    output Y
);

assign Y = (~reset) & enable & input_a & input_b;

endmodule