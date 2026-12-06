
// flip every bit only when neg = 1 then add neg as the +1
// only when neg = 1 tho
module cond_negate16(
 input [15:0] in,
 input neg,
 output [15:0] out
);

wire [15:0] flipped;
xor flip[15:0](flipped, in, neg);

adder16 plus_one(
 .A(flipped),
 .B(16'b0),
 .c_in(neg),
 .S(out),
 .c_out()
);

endmodule