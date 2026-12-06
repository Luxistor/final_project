`timescale 1ns / 1ps

module mul16_signed(
 input [15:0] x,
 input [15:0] y,
 output [31:0] P
);

// answer is negative if only one of the inputs is negative
wire is_neg;
xor sign_check(is_neg, x[15], y[15]);

// negate each input if its sign bit is set
wire [15:0] x_abs, y_abs;
cond_negate16 abs_x(
 .in(x),
 .neg(x[15]),
 .out(x_abs)
);

cond_negate16 abs_y(
 .in(y),
 .neg(y[15]),
 .out(y_abs)
);

// both positive now, just do unsigned mult
wire [31:0] product;
mul16_unsigned mult(
 .x(x_abs),
 .y(y_abs),
 .P(product)
);

// negate the product if the answer should be negative
cond_negate32 apply_sign(
 .in(product),
 .neg(is_neg),
 .out(P)
);

endmodule