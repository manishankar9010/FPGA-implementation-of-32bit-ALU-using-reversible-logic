`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 15:04:57
// Design Name: 
// Module Name: subtractor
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


module subtractor(d,bor,g,a,b);
input [31:0]a,b;
output [31:0]d;
output bor;
output [31:0]g;
wire [31:0]w0,w1;
feynman_gate g1(g,d,a,b);
fredkin_gate g2(w0,bor,w1,g,b,1'b0);
endmodule
