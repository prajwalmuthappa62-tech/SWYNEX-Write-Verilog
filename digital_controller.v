// SWYNEX VLSI Design Internship - Task 02: Write Verilog
// Module: digital_controller
// Logic: Synchronous active-high reset, active-high enable, 2-input AND logic
// Equation: out = (~reset) & enable & input_a & input_b

module digital_controller (
    input  wire clk,      // Rising-edge clock
    input  wire reset,    // Synchronous active-high reset (1 = clear output to 0)
    input  wire enable,   // Active-high enable (0 = hold output at 0)
    input  wire input_a,  // 1-bit input A
    input  wire input_b,  // 1-bit input B
    output reg  out       // Registered 1-bit output
);

    always @(posedge clk) begin
        if (reset) begin
            out <= 1'b0;
        end else if (enable) begin
            out <= input_a & input_b;
        end else begin
            out <= 1'b0;
        end
    end

endmodule