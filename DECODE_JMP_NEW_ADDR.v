`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 04:05:49 PM
// Design Name: 
// Module Name: DECODE_JMP_NEW_ADDR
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


module DECODE_JMP_NEW_ADDR(
    input [31:0] pc_in,
    input [25:0] target_addr,
    input branch_mux_ctrl,
    output [31:0] pc_jump_out,
    output branch_out_mux_ctrl
    );
    
    assign pc_jump_out = {pc_in[31:28], target_addr, 2'b00};
    assign branch_out_mux_ctrl = branch_mux_ctrl;
    
endmodule
