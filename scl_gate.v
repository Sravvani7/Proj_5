module scl_gate(
input a1,a2,a3,a4,
output y1,y2,y3,y4
    );
    assign y1 = a1;
    assign y2 = a2;
    assign y3 = a3;
    assign y4 = (a1 & (a2 | a3) ^ a4); 
endmodule