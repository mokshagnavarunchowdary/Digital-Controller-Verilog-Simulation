
`timescale 1ns/1ps

module tb_digital_controller;

reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;
reg expected_output;

integer i;

digital_controller uut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin
$dumpfile("controller_wave.vcd");
$dumpvars(0, tb_digital_controller);

    $monitor("R=%b E=%b A=%b B=%b Y=%b Expected=%b",
    reset, enable, input_a, input_b,
    output_y, expected_output);

    for (i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;

        if (i == 7)
            expected_output = 1'b1;
        else
            expected_output = 1'b0;

        #10;

        if (output_y !== expected_output)
            $display("FAIL at test %0d", i);
        else
            $display("PASS at test %0d", i);

    end

    $finish;

end

endmodule
