
module top_tb();
reg [7:0]in;
reg clk,rst;
wire [7:0]de;
top dut (in,clk,rst,de); 
initial
    begin 
        clk = 1'b1;
    end
always #5 clk = ~clk;
initial
    begin
        rst = 1'b0;
        #10 rst = 1'b1;
        in = 8'haa;
        #100 in = 8'hfe;
        #100 in = 8'h9c;
        #100 in = 8'h68;
        #100 $finish();
    end
endmodule