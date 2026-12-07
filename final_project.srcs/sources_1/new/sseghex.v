`timescale 1ns / 1ps

module sseghex(
	input w,
	input x,
	input y,
	input z,
	output A,
	output B,
	output C,
	output D,
	output E,
	output F,
	output G
);

wire X2_01, X2_02, X2_03, X2_04, X2_05, X2_06, X2_07, X2_08, X2_8, X2_10, X2_11, X2_12, X2_13, X2_14, X2_15, X2_16, X79, X80, X81, X82;


decoder #(4,1) U2 (
	.data_out( {X2_16,X2_15,X2_14,X2_13,X2_12,X2_11,X2_10,1'bx,X2_08,X2_07,X2_06,X2_05,X2_04,X2_03,X2_02,X2_01} ),
	.address_in( {w,x,y,z} ),
	.en_in( 1'b1)
);

or U12 (A,X2_02, X2_05, X2_12, X2_14);

or U17 (B,X2_06, X2_07, X2_12, X2_13, X2_15, X2_16);

or U28 (C,X2_03, X2_13, X2_15, X2_16);

or U35 (D,X2_02, X2_05, X2_08, X2_11, X2_16);

or U43 (E,X2_02, X2_04, X2_05, X2_06, X2_08, X2_10);

or U62 (F,X2_02, X2_03, X2_04, X2_08, X2_14);

or U68 (G,X2_01, X2_02, X2_08, X2_13);

not U79 (X79,w);

not U80 (X80,x);

not U81 (X81,y);

not U82 (X82,z);

endmodule
