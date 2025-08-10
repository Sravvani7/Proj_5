
module fredkin_gate(
input a,b,c,
output p,q,r
    );
    assign p = a;
     assign q = ((~a & b) ^ (a & c));
     assign r = ((~a & c) ^ (a & b));
endmodule