module logic_design_tb;

reg reset, enable, input_a, input_b;
wire Y;

logic_design dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .Y(Y)
);

initial begin
    $dumpfile("logic_wave.vcd");
    $dumpvars(0, logic_design_tb);
    $display("reset enable input_a input_b | Y");

    // Test 1: Normal input
    reset = 0; enable = 1;
    input_a = 1; input_b = 1;
    #10;
    $display("  %b      %b      %b      %b    | %b",
    reset, enable, input_a, input_b, Y);

    // Test 2: Enable disabled
    reset = 0; enable = 0;
    input_a = 1; input_b = 1;
    #10;
    $display("  %b      %b      %b      %b    | %b",
    reset, enable, input_a, input_b, Y);

    // Test 3: Reset asserted
    reset = 1; enable = 1;
    input_a = 1; input_b = 1;
    #10;
    $display("  %b      %b      %b      %b    | %b",
    reset, enable, input_a, input_b, Y);
    // Test 4: Unknown input
      reset = 0; enable = 1;
      input_a = 1'bx; input_b = 1;
      #10;
      $display("  %b      %b      %b      %b    | %b",
      reset, enable, input_a, input_b, Y);

    $finish;
end

endmodule