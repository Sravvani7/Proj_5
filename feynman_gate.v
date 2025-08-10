module feynman_gate(
input a,b,
output p,q
    );
    assign p = a;
    assign q = a ^ b;
endmodule