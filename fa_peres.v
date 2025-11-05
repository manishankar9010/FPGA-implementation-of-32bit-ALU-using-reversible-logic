`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 13:50:06
// Design Name: 
// Module Name: fa_peres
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


module fa_peres(s,cout,g,a,b,cin);
input [31:0]a,b,cin;
output [31:0]s;
output cout;
output [31:0]g;
wire [31:0]x,y,z;
wire [31:0]w[1:0];

peres_gate p1(g,w0,w1,a,b,1'b0);
peres_gate p2(x,s,cout,w0,cin,w1);

assign y=w0;
assign z=w1;
endmodule
