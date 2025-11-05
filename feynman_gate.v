`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 13:32:54
// Design Name: 
// Module Name: feynman_gate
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


module feynman_gate(p,q,a,b);
input [31:0]a,b;
output [31:0]p,q;

assign p=a;
assign q=a^b;
endmodule
