
module d_ff(
    input clk,
    input rst,
    input d,
    output reg q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;  // Reset condition: set output to 0
        else
            q <= d;     // Normal D flip-flop behavior
    end
endmodule