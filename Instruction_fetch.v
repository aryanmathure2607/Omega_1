`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:45:18 PM
// Design Name: 
// Module Name: Instruction_fetch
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


module Instruction_fetch(
    input [7:0] PC,
    input reset,
    output [31:0] Instruction_Code
    );

    //reg [7:0] PC;
    // Instantiate the Instrusction memory here
    Instruction_Memory InstrMem(
    .PC(PC),
    .reset(reset),
    .Instruction_Code(Instruction_Code)
    );

endmodule
