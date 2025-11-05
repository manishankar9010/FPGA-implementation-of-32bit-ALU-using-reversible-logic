`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.09.2025 05:06:39
// Design Name: 
// Module Name: not_gate_tb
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


module not_gate_tb;
reg [31:0]a;
wire [31:0]q,g;
not_gate uut(q,g,a);
initial 
    begin
        a=8'h05;
     #10 a=8'h0A;
     #10 a=8'h00;
     #10 a=8'h1;
    end
endmodule
