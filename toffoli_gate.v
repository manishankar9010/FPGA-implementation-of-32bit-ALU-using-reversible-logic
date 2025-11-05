`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 13:37:45
// Design Name: 
// Module Name: toffoli_gate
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


module toffoli_gate(p,q,r,a,b,c);
input [31:0]a,b,c;
output [31:0]p,q,r;
assign p=a; 
assign q=b; 
assign r=c^(a&b);
endmodule
