module ha_peres_gate_tb;
reg [31:0]a,b; 
wire [31:0]s;
wire cout;
wire [31:0]g;
ha_peres_gate uut(s,cout,g,a,b);
initial 
    begin
        a=8'h05;b=8'h0A;
      #10 a=32'd256;b=32'd255;
     end      
endmodule