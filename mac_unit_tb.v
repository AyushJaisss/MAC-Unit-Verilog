`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.04.2026 20:15:28
// Design Name: 
// Module Name: mac_unit_tb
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


`timescale 1ns / 1ps

module mac_unit_tb;

reg clk;
reg reset;
reg [7:0] A, B;
wire [15:0] Y;

mac_unit uut (
    .clk(clk),
    .reset(reset),
    .A(A),
    .B(B),
    .Y(Y)
);

// Clock generation
always #5 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;
    A = 0; B = 0;

    #10 reset = 0;

    #10 A = 2; B = 3;
    #10 A = 4; B = 5;
    #10 A = 1; B = 7;
    #10 A = 3; B = 2;

    #50 $finish;
end

endmodule