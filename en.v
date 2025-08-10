
module en(
input [7:0]in,
input clk,rst,
output [7:0]en
    );
    wire [7:0]s;
    wire [5:0]t,f;
    wire [1:0]a;
    wire [3:0]op;
//    wire clk,rst;
    scl_gate s1 (in[3],in[2],in[1],in[0],s[3],s[2],s[1],s[0]);
    scl_gate s2 (in[7],in[6],in[5],in[4],s[7],s[6],s[5],s[4]);    
    
    toffoli_gate t1 (s[2],s[1],s[0],t[2],t[1],t[0]);
    toffoli_gate t2 (s[7],s[6],s[5],t[5],t[4],t[3]); 
    
    fredkin_gate f1 (t[2],t[1],t[0],f[2],f[1],f[0]);
    fredkin_gate f2 (t[5],t[4],t[3],f[5],f[4],f[3]);
    
    feynman_gate f11 (s[4],s[3],a[1],a[0]);
    
    lfsr l2 (clk,rst,{op[3:0]});
    
    xor x1 (en[7],f[5],op[3]);
    xor x2 (en[6],f[4],op[2]);
    xor x3 (en[5],f[3],op[1]);
    xor x4 (en[4],a[1],op[0]);
    xor x5 (en[3],a[0],op[3]);
    xor x6 (en[2],f[2],op[2]);
    xor x7 (en[1],f[1],op[1]);
    xor x8 (en[0],f[0],op[0]);

endmodule
