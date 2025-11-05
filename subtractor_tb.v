`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 15:25:06
// Design Name: 
// Module Name: subtractor_tb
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


module subtractor_tb;
reg a,b; 
wire d,bor;
wire [2:0]g;
subtractor uut(d,bor,g,a,b);
initial 
    begin
        repeat(20)
            begin
            {a,b}=$random;
            #1;
            end
     end      
endmodule
