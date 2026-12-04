module mul16_unsigned(
 input [15:0] x,
 input [15:0] y,
 output [31:0] P
);

wire [15:0] t0, t1, t2, t3, t4, t5, t6, t7,
            t8, t9, t10, t11, t12, t13, t14, t15;

wire [15:0] s1, s2, s3, s4, s5, s6, s7,
            s8, s9, s10, s11, s12, s13, s14, s15;

wire c1, c2, c3, c4, c5, c6, c7,
     c8, c9, c10, c11, c12, c13, c14, c15;

and and0[15:0]  (t0,  x, y[0]);
and and1[15:0]  (t1,  x, y[1]);
and and2[15:0]  (t2,  x, y[2]);
and and3[15:0]  (t3,  x, y[3]);
and and4[15:0]  (t4,  x, y[4]);
and and5[15:0]  (t5,  x, y[5]);
and and6[15:0]  (t6,  x, y[6]);
and and7[15:0]  (t7,  x, y[7]);
and and8[15:0]  (t8,  x, y[8]);
and and9[15:0]  (t9,  x, y[9]);
and and10[15:0] (t10, x, y[10]);
and and11[15:0] (t11, x, y[11]);
and and12[15:0] (t12, x, y[12]);
and and13[15:0] (t13, x, y[13]);
and and14[15:0] (t14, x, y[14]);
and and15[15:0] (t15, x, y[15]);

adder16 adder1(
 .A({1'b0, t0[15:1]}),
 .B(t1),
 .c_in(1'b0),
 .S(s1),
 .c_out(c1)
);

adder16 adder2(
 .A({c1, s1[15:1]}),
 .B(t2),
 .c_in(1'b0),
 .S(s2),
 .c_out(c2)
);

adder16 adder3(
 .A({c2, s2[15:1]}),
 .B(t3),
 .c_in(1'b0),
 .S(s3),
 .c_out(c3)
);

adder16 adder4(
 .A({c3, s3[15:1]}),
 .B(t4),
 .c_in(1'b0),
 .S(s4),
 .c_out(c4)
);

adder16 adder5(
 .A({c4, s4[15:1]}),
 .B(t5),
 .c_in(1'b0),
 .S(s5),
 .c_out(c5)
);

adder16 adder6(
 .A({c5, s5[15:1]}),
 .B(t6),
 .c_in(1'b0),
 .S(s6),
 .c_out(c6)
);

adder16 adder7(
 .A({c6, s6[15:1]}),
 .B(t7),
 .c_in(1'b0),
 .S(s7),
 .c_out(c7)
);

adder16 adder8(
 .A({c7, s7[15:1]}),
 .B(t8),
 .c_in(1'b0),
 .S(s8),
 .c_out(c8)
);

adder16 adder9(
 .A({c8, s8[15:1]}),
 .B(t9),
 .c_in(1'b0),
 .S(s9),
 .c_out(c9)
);

adder16 adder10(
 .A({c9, s9[15:1]}),
 .B(t10),
 .c_in(1'b0),
 .S(s10),
 .c_out(c10)
);

adder16 adder11(
 .A({c10, s10[15:1]}),
 .B(t11),
 .c_in(1'b0),
 .S(s11),
 .c_out(c11)
);

adder16 adder12(
 .A({c11, s11[15:1]}),
 .B(t12),
 .c_in(1'b0),
 .S(s12),
 .c_out(c12)
);

adder16 adder13(
 .A({c12, s12[15:1]}),
 .B(t13),
 .c_in(1'b0),
 .S(s13),
 .c_out(c13)
);

adder16 adder14(
 .A({c13, s13[15:1]}),
 .B(t14),
 .c_in(1'b0),
 .S(s14),
 .c_out(c14)
);

adder16 adder15(
 .A({c14, s14[15:1]}),
 .B(t15),
 .c_in(1'b0),
 .S(s15),
 .c_out(c15)
);

assign P[0]  = t0[0];
assign P[1]  = s1[0];
assign P[2]  = s2[0];
assign P[3]  = s3[0];
assign P[4]  = s4[0];
assign P[5]  = s5[0];
assign P[6]  = s6[0];
assign P[7]  = s7[0];
assign P[8]  = s8[0];
assign P[9]  = s9[0];
assign P[10] = s10[0];
assign P[11] = s11[0];
assign P[12] = s12[0];
assign P[13] = s13[0];
assign P[14] = s14[0];
assign P[15] = s15[0];

assign P[31:16] = {c15, s15[15:1]};

endmodule