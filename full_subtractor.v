`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 15:32:44
// Design Name: 
// Module Name: full_subtractor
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


module full_subtractor(d,bor,a,b,cin);
input [31:0]a,b,cin;
output [31:0]d;
output bor;
wire [31:0]x[3:0];
wire [31:0] w1,w2,w3,w4;
feynman_gate g1(x0,w1,a,b); 
feynman_gate g2(x1,d,w1,cin); 

fredkin_gate g3(x2,w2,w3,a,b,1'b0);
peres_gate g4(x3,w4,bor,(~w1),cin,w2);

endmodule
