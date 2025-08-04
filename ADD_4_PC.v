`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/04/2025 03:34:39 PM
// Design Name: 
// Module Name: ADD_4_PC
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


module ADD_4_PC(
    input [31:0] PC,
    output [31:0] PC_OUT
    );
    
    assign PC_OUT = PC + 4;
    
endmodule
