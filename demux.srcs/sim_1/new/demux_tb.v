`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 18.06.2026 20:16:22
// Design Name: 
// Module Name: demux_tb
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


module demux_tb(
 );
 reg s;
 reg in;
 wire [1:0] y;
 integer i;
 
 demux_1_2 dut(s,in,y);
 
 initial
 begin
 {s,in} = 0;
 end
 
 initial
 begin
 $monitor("the value of s is %b,value of in is %b,value of y is %b",s,in,y);
 
 for(i = 0; i<4;i = i+1)begin
 #1;
 {s,in} = i;
 end
 
 end
endmodule
