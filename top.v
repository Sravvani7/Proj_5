
module top(
input [7:0]in,
input clk,rst,
output [7:0]de
    );
    wire [7:0]en;
    en e1 ({in[7:0]},clk,rst,{en[7:0]});//encryption
    de d1 ({en[7:0]},clk,rst,{de[7:0]});//encryption
endmodule
