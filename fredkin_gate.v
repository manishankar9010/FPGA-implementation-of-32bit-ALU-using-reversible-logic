`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 13:44:51
// Design Name: 
// Module Name: fredkin_gate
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


module fredkin_gate(p,q,r,a,b,c);
input [31:0]a,b,c;
output [31:0]p,q,r; 
assign p=a;
assign q=(~a&b)^(a&c);
assign r=(a&b)^(~a&c);
endmodule
