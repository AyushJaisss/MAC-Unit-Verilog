`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 15.04.2026 20:13:12
// Design Name: 
// Module Name: mac_unit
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


module mac_unit(
    input clk,
    input reset,
    input [7:0] A,
    input [7:0] B,
    output reg [15:0] Y
    );
    always @(posedge clk or posedge reset) begin
    if (reset)
        Y <= 16'd0;
    else
        Y <= Y + (A * B);
end

endmodule

