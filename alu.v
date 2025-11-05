`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.09.2025 09:35:14
// Design Name: 
// Module Name: alu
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


module alu(out,cout,g,sel,a,b);
input [31:0] a,b;
input  [2:0] sel;
output reg [31:0]out,g;
output reg cout;
wire [31:0]x,y,an,o,n,sl,sr,xorg;
wire w_c0,w_c1;
wire [31:0]g1,g2,g3,g4,g5,g6;
parameter add=3'b000,sub=3'b001,land=3'b010,lor=3'b011,lnot=3'b100,lshl=3'b101,lshr=3'b110,lxor=3'b111;
ha_peres_gate ha(x,w_c0,g1,a,b);
subtractor subt(y,w_c1,g2,a,b);
and_gate ga1(an,g3,a,b);
or_gate ga2(o,g4,a,b);
not_gate ga3(n,g5,a);
lshiftleft shl(sl,a);
lshiftright shr(sr,a);
feynman_gate lxorg(g6,xorg,a,b);

always@(*)
    begin
        case(sel)
            add:
                begin
                    out=x;
                    cout=w_c0;
                    g=g1;
                end
            sub:
                begin
                    out=y;
                    cout=w_c1;
                    g=g2;
                end
            land:
                 begin
                 out=an;
                 g=g3;
                 end
            lor:
                begin
                out=o;
                g=g4;
                end
            lnot:
                 begin
                 out=n;
                 g=g5;
                 end
            lshl:
                 out=sl;
            lshr:
                out=sr;
            lxor:
                begin
                out=xorg;
                g=g6;
                end
            default: out=32'dx;
        endcase
    end
endmodule
