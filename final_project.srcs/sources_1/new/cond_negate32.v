// same idea as corresponding 16 bit circuit
module cond_negate32(
 input [31:0] in,
 input neg,
 output [31:0] out
);

wire [31:0] flipped;
wire low_carry;
xor flip[31:0](flipped, in, neg);

adder16 plus_one_low(
 .A(flipped[15:0]),
 .B(16'b0),
 .c_in(neg),
 .S(out[15:0]),
 .c_out(low_carry)
);

adder16 plus_one_high(
 .A(flipped[31:16]),
 .B(16'b0),
 .c_in(low_carry),
 .S(out[31:16]),
 .c_out()
);

endmodule