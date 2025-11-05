`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 13:47:44
// Design Name: 
// Module Name: peres_gate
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


module peres_gate(p,q,r,a,b,c);
input [31:0]a,b,c;  
output [31:0]p,q,r; 
assign p=a;
assign q=a^b;
assign r=(a&b)^c;
endmodule
