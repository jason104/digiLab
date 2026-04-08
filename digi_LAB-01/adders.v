`ifndef ADDERS
`define ADDERS
`include "gates.v"

// half adder, gate level modeling
module HA(output C, S, input A, B);
	XOR g0(S, A, B);
	AND g1(C, A, B);
endmodule

// full adder, gate level modeling
module FA(output CO, S, input A, B, CI);
	wire c0, s0, c1, s1;
	HA ha0(c0, s0, A, B);
	HA ha1(c1, s1, s0, CI);
	assign S = s1;
	OR or0(CO, c0, c1);
endmodule

// adder without delay, register-transfer level modeling
module adder_rtl(
	output C3,       // carry output
	output[2:0] S,   // sum
	input[2:0] A, B, // operands
	input C0         // carry input
	);
	assign {C3, S} = A+B+C0;
endmodule

//  ripple-carry adder, gate level modeling
//  Do not modify the input/output of module
module rca_gl(
	output C3,       // carry output
	output[2:0] S,   // sum
	input[2:0] A, B, // operands
	input C0         // carry input
	);

	// TODO:: Implement gate-level RCA
	wire c1, c2;
	FA fa0(c1, S[0], A[0], B[0], C0);
	FA fa1(c2, S[1], A[1], B[1], c1);
	FA fa2(C3, S[2], A[2], B[2], c2);
	
endmodule

// carry-lookahead adder, gate level modeling
// Do not modify the input/output of module
module cla_gl(
	output C3,       // carry output
	output[2:0] S,   // sum
	input[2:0] A, B, // operands
	input C0         // carry input
	);

	// TODO:: Implement gate-level CLA	
	wire c[2:0], p[2:0], q[2:0], g[2:0], w0, w1, w2, dc;

	FA fa1(dc, S[0], A[0], B[0], C0);
	OR or1(p[0], A[0], B[0]);
	AND ad1(g[0], A[0], B[0]);
	AND ad2(w0, p[0], C0);
	OR or2(c[1], g[0], w0);

	FA fa2(dc, S[1], A[1], B[1], c[1]);
	OR or3(p[1], A[1], B[1]);
	AND ad3(g[1], A[1], B[1]);
	AND ad4(w1, p[1], g[0]);
	AND ad5(w2, p[1], w0);
	OR or4(w3, g[1], w1);
	OR or5(c[2], w2, w3);

	FA fa3(dc, S[2], A[2], B[2], c[2]);
	OR or6(p[2], A[2], B[2]);
	AND ad6(g[2], A[2], B[2]);
	AND ad7(w4, p[2], g[1]);
	AND ad8(w5, p[2], w1);
	AND ad9(w6, p[2], w2);
	OR4 or7(C3, g[2], w4, w5, w6);
		
endmodule

`endif
