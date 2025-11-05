`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 19:17:53
// Design Name: 
// Module Name: full_subtractor_tb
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


module full_subtractor_tb;
reg a,b,cin;
wire d,bor;
wire [3:0]g;

full_subtractor uut(d,bor,g,a,b,cin);
initial 
    begin
        repeat(20)
            begin
            {a,b,cin}=$random;
            #1;
            end
     end      
endmodule
