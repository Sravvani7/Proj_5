
module lfsr(
    input clk,
    input rst,
    output [3:0] op
);
    wire feedback;

    assign feedback = op[1] ~^ op[3];

    // Instantiate D flip-flops with reset
    d_ff d1 (.clk(clk), .rst(rst), .d(feedback), .q(op[0]));
    d_ff d2 (.clk(clk), .rst(rst), .d(op[0]), .q(op[1]));
    d_ff d3 (.clk(clk), .rst(rst), .d(op[1]), .q(op[2]));
    d_ff d4 (.clk(clk), .rst(rst), .d(op[2]), .q(op[3]));

endmodule