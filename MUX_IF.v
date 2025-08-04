`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2025 03:37:37 PM
// Design Name: 
// Module Name: MUX_IF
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


module MUX_IF(
    input  [31:0] pc_one,
    input  [31:0] pc_two,
    input         branch_ctrl,
    output reg [31:0] pc_out
);

    always @(*) begin 
        if (branch_ctrl == 1'b0) begin
            pc_out = pc_one;
        end else begin
            pc_out = pc_two;
        end
    end

endmodule
