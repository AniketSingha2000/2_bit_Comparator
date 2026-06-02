// Enter RTL Code
module comparator_2bit (
    input  [1:0]a,b,
    output gt, eq, lt
);

wire [12:1]w;

//not gate
not n1(w[1], a[1]);
not n2(w[2], a[0]);
not n3(w[3], b[1]);
not n4(w[4], b[0]);

// greater than(a > b)
and a1(w[5], a[0], w[3], w[4]);
and a2(w[6], a[1], w[3]);
and a3(w[7], a[1], a[0], w[4]);
or o1(gt, w[5], w[6], w[7]);

// equals to (a == b)
xnor x1(w[8], a[0], b[0]);
xnor x2(w[9], a[1], b[1]);
and a7(eq, w[8], w[9]);

// less than(a < b)
and a4(w[10], w[1], w[2], b[0]);
and a5(w[11], w[2], b[1], b[0]);
and a6(w[12], w[1], b[1]);
or o3(lt, w[10], w[11], w[12]);


endmodule