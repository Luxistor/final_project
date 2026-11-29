`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/28/2026 10:44:20 PM
// Design Name: 
// Module Name: ssegdraft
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


//wires to represent !inputs
wire notw;
wire notx;
wire noty;
wire notz;

not not1(notw,w);
not not2(notx,x);
not not3(noty,y);
not not4(notz,z);


//wires to represent each number 0-15
wire n0;
wire n1;
wire n2;
wire n3;
wire n4;
wire n5;
wire n6;
wire n7;
wire n8;
wire n9;
wire n10;
wire n11;
wire n12;
wire n13;
wire n14;
wire n15;

//Truth table, basically
and and0(n0,notw,notx,noty,notz);
and and1(n1,notw,notx,noty,z);
and and2(n2,notw,notx,y,notz);
and and3(n3,notw,notx,y,z);
and and4(n4,notw,x,noty,notz);
and and5(n5,notw,x,noty,z);
and and6(n6,notw,x,y,notz);
and and7(n7,notw,x,y,z);
and and8(n8,w,notx,noty,notz);
and and9(n9,w,notx,noty,z);
and and10(n10,w,notx,y,notz);
and and11(n11,w,notx,y,z);
and and12(n12,w,x,noty,notz);
and and13(n13,w,x,noty,z);
and and14(n14,w,x,y,notz);
and and15(n15,w,x,y,z);

//Seven Segment pinout
or orA(A,n1,n4,n11,n13);
or orB(B,n5,n6,n11,n12,n14,n15);
or orC(C,n2,n12,n14,n15);
or orD(D,n1,n4,n7,n10,n15);
or orE(E,n1,n3,n4,n5,n7,n9);
or orF(F,n1,n2,n3,n7,n13);
or orG(G,n0,n1,n7,n12);



endmodule
