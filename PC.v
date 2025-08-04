`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/02/2025 10:56:14 PM
// Design Name: 
// Module Name: PC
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


module PC(
    input clk,
    input rst,
    input [31:0] pc_in,    // Reset signal
    output reg [31:0] pc_out // Current PC value
);
    
    always @(posedge clk) begin
        if (rst)
            pc_out = 32'b0; // Reset PC to 0
        else
            pc_out <= pc_in; // Update PC with new value
    end
    
endmodule
