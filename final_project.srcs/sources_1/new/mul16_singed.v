`timescale 1ns / 1ps

module mul16_signed(
 input [15:0] x,
 input [15:0] y,
 output [31:0] P
);

wire is_neg;
xor sign_check(is_neg, x[15], y[15]);

wire [15:0] x_flipped, x_negated, x_abs;
not flip_x[15:0](x_flipped, x);

adder16 negate_x(
 .A(x_flipped),
 .B(16'b0),
 .c_in(1'b1),
 .S(x_negated),
 .c_out()
);

multibit_mux #(.NUM_INPUTS(2), .BUS_WIDTH(16)) x_abs_mux(
 .data_out(x_abs),
 .select_in(x[15]),
 .data_in({x_negated, x})
);

wire [15:0] y_flipped, y_negated, y_abs;
not flip_y[15:0](y_flipped, y);

adder16 negate_y(
 .A(y_flipped),
 .B(16'b0),
 .c_in(1'b1),
 .S(y_negated),
 .c_out()
);

multibit_mux #(.NUM_INPUTS(2), .BUS_WIDTH(16)) y_abs_mux(
 .data_out(y_abs),
 .select_in(y[15]),
 .data_in({y_negated, y})
);

wire [31:0] product;
mul16_unsigned mult(
 .x(x_abs),
 .y(y_abs),
 .P(product)
);

wire [31:0] product_flipped, product_negated;
wire low_carry;
not flip_product[31:0](product_flipped, product);

adder16 negate_low(
 .A(product_flipped[15:0]),
 .B(16'b0),
 .c_in(1'b1),
 .S(product_negated[15:0]),
 .c_out(low_carry)
);

adder16 negate_high(
 .A(product_flipped[31:16]),
 .B(16'b0),
 .c_in(low_carry),
 .S(product_negated[31:16]),
 .c_out()
);

multibit_mux #(.NUM_INPUTS(2), .BUS_WIDTH(32)) output_mux(
 .data_out(P),
 .select_in(is_neg),
 .data_in({product_negated, product})
);

endmodule