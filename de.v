
module de(
input [7:0]en,
input clk,rst,
output [7:0]de
    );
    wire [7:0]x;
    wire [3:0]op;
    wire [5:0]f,t;
    wire [1:0]a;
//    wire clk,rst;
    lfsr l2 (clk,rst,{op[3:0]});
    xor x1 (x[7],op[3],en[7]);
    xor x2 (x[6],op[2],en[6]);
    xor x3 (x[5],op[1],en[5]);
    xor x4 (x[4],op[0],en[4]);
    xor x5 (x[3],op[3],en[3]);
    xor x6 (x[2],op[2],en[2]);
    xor x7 (x[1],op[1],en[1]);
    xor x8 (x[0],op[0],en[0]);
    
    fredkin_gate f1 (x[7],x[6],x[5],f[5],f[4],f[3]);
    fredkin_gate f2 (x[2],x[1],x[0],f[2],f[1],f[0]);
    
    toffoli_gate t1 (f[5],f[4],f[3],t[5],t[4],t[3]);
    toffoli_gate t2 (f[2],f[1],f[0],t[2],t[1],t[0]);
    
    feynman_gate f11 (x[4],x[3],a[1],a[0]);
    
    scl_gate s1 (t[5],t[4],t[3],a[1],de[7],de[6],de[5],de[4]);
    scl_gate s2 (a[0],t[2],t[1],t[0],de[3],de[2],de[1],de[0]);
    
endmodule