`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2025 04:11:47 PM
// Design Name: 
// Module Name: EX_ADD_SIGNEXT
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


module EX_ADD_SIGNEXT(
    input [31:0] pc_in,
    input [31:0] signext,
    output [31:0] pc_EXMEM
    );
    
    assign pc_EXMEM = pc_in + signext;
endmodule
