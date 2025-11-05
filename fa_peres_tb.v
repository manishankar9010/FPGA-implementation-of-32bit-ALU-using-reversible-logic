`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.09.2025 14:22:45
// Design Name: 
// Module Name: fa_peres_tb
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


module fa_peres_tb;
reg a,b,cin; 
wire s,cout;
wire [3:0]g;

fa_peres uut(s,cout,g,a,b,cin);
initial 
    begin
        repeat(20)
            begin
            {a,b,cin}=$random;
            #1;
            end
     end      
endmodule
