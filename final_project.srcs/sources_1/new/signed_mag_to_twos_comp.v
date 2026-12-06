// signed magnitude >> twos complement
module signed_mag_to_twos_comp(
 input [15:0] sm,
 output [15:0] tc
);

cond_negate16 apply_sign(
 .in({1'b0, sm[14:0]}),
 .neg(sm[15]),
 .out(tc)
);

endmodule