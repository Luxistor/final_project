`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:43:10 PM
// Design Name: 
// Module Name: 7segDRAFT
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module 7segDRAFT(
	input w,
	input x,
	input y,
	input z,
    input sw4,
	input sw5,
	input sw6,
	input sw7,
	input sw8,
	output DPS,
	output A,
	output B,
	output C,
	output D,
	output E,
	output F,
	output G,
	output AN0,
	output AN1,
	output AN2,
	output AN3
);

wire X49, X55, X73_0, X73_2, X73_3, X73_5, X73_6, X73_8, X73_10, X73_11, X73_13, X73_15, X73_16, X77, X79, X87, X92, X98, X102, X104, X106, X108, X109, X111, X113, X115, X117, X119, X121, X123, X125, X127, X139_0, X139_1, X139_2, X139_3, X139_4, X139_5, X139_6, X139_7, X139_8, X139_9, X139_11, X139_12, X139_13, X139_14, X139_15, X139_16, X140;


mux #(16,1) U49 (
	.data_out(X49),
	.select_in( {w,x,y,z} ),
	.data_in( {1'bx,1'bx,1'b1,1'bx,1'b1,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'b1,1'bx,1'bx,1'b1,1'bx} )
);

mux #(16,1) U55 (
	.data_out(X55),
	.select_in( {w,x,y,z} ),
	.data_in( {1'b1,1'b1,1'bx,1'b1,1'b1,1'bx,1'bx,1'bx,1'bx,1'b1,1'b1,1'bx,1'bx,1'bx,1'bx,1'bx} )
);

decoder #(4,1) U73 (
	.data_out( {X73_16,X73_15,1'bx,X73_13,1'bx,X73_11,X73_10,1'bx,X73_8,1'bx,1'bx,X73_5,1'bx,X73_3,X73_2,1'bx} ),
	.address_in( {w,x,y,z} ),
	.en_in( 1'b1)
);

or U77 (X77,X73_3, X73_13, X73_15, X73_16);

or U79 (X79,X73_2, X73_5, X73_8, X73_10, X73_11, X73_16);

not U87 (X87,w);

not U92 (X92,x);

not U98 (X98,y);

not U102 (X102,z);

and U104 (X104,z, X87);

and U106 (X106,x, X87, X98, X102);

and U108 (X108,w, z, X92, X98);

or U109 (X109,X104, X106, X108);

and U111 (X111,z, X87, X92);

and U113 (X113,x, y, z, X87);

and U115 (X115,w, x, z, X98);

and U117 (X117,y, X87, X92, X102);

or U119 (X119,X111, X113, X115, X117);

and U121 (X121,X87, X92, X98);

and U123 (X123,x, y, z, X87);

and U125 (X125,w, x, X98, X102);

or U127 (X127,X121, X123, X125);

decoder #(4,1) U139 (
	.data_out( {X139_16,X139_15,X139_14,X139_13,X139_12,X139_11,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx,1'bx} ),
	.address_in( {w,x,y,z} ),
	.en_in( 1'b1)
);

or U140 (X140,X139_11, X139_12, X139_13, X139_14, X139_15, X139_16);

mux #(2,1) U148 (
	.data_out(A),
	.select_in( {X140} ),
	.data_in( {1'bx,X49} )
);

mux #(2,1) U161 (
	.data_out(B),
	.select_in( {X140} ),
	.data_in( {1'b1,X55} )
);

mux #(2,1) U168 (
	.data_out(C),
	.select_in( {X140} ),
	.data_in( {1'b1,X77} )
);

mux #(2,1) U173 (
	.data_out(D),
	.select_in( {X140} ),
	.data_in( {1'bx,X79} )
);

mux #(2,1) U177 (
	.data_out(E),
	.select_in( {X140} ),
	.data_in( {1'bx,X109} )
);

mux #(2,1) U182 (
	.data_out(F),
	.select_in( {X140} ),
	.data_in( {1'bx,X119} )
);

mux #(2,1) U186 (
	.data_out(G),
	.select_in( {X140} ),
	.data_in( {1'bx,X127} )
);

assign DPS = sw4;
assign AN0 = sw5;
assign AN1 = sw6;
assign AN2 = sw7;
assign AN3 = sw8;


endmodule
