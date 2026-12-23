// Swynex VLSI Internship – Task 01: Specify Logic
// Proposed implementation: registered output with active-high synchronous reset.
// Clock/reset behaviour is an explicit assumption because the supplied CSV has no clock field.
module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);
    always @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else
            output_y <= enable & input_a & input_b;
    end
endmodule
