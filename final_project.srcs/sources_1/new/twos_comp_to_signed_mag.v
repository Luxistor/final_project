// twos complement -> signed magnitude
module twos_comp_to_signed_mag(
 input [31:0] tc,
 output [31:0] sm
);

wire [31:0] mag;
cond_negate32 get_mag(
 .in(tc),
 .neg(tc[31]),
 .out(mag)
);

// put the sign back on top
assign sm = {tc[31], mag[30:0]};

endmodule