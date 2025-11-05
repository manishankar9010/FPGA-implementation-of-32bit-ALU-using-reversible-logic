`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.09.2025 10:28:32
// Design Name: 
// Module Name: alu_tb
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



module alu_tb;
reg  [31:0]a,b;
reg [2:0]sel;
wire cout;
wire [31:0]out,g;
alu  uut(out,cout,g,sel,a,b);

initial 
    begin
       a=8'h05;b=8'h0A;sel=3'b000;
   #10;a=8'h0F;b=8'h0A;sel=3'b001;
   #10;a=8'h0F;b=8'h0A;sel=3'b010;
   #10;a=8'h05;b=8'h0A;sel=3'b011;
   #10;a=8'h0F;b=8'h0A;sel=3'b100;
   #10;a=8'h0F;b=8'h0A;sel=3'b101;
   #10;a=8'h0F;b=8'h0A;sel=3'b110;
   #10;a=8'h0F;b=8'h0A;sel=3'b111;
    end
endmodule
