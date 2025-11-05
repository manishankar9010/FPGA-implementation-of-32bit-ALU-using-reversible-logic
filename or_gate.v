`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.09.2025 05:47:26
// Design Name: 
// Module Name: or_gate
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


module or_gate(q,g,a,b);
input [31:0]a,b;
output [31:0]q;
output [31:0]g;
wire [31:0]w0,w1,w2,w3,w4;
wire [31:0]x;
wire [31:0]y;
assign g=a;
not_gate  ga1(w0,x,a);
not_gate   ga2(w1,y,b);
and_gate   ga3(w2,w3,w0,w1);
not_gate ga4(q,w4,w2);
endmodule
