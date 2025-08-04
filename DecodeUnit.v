`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:21:13 PM
// Design Name: 
// Module Name: decode_unit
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


module decode_unit (
    input [31:0] instruction, // 32-bit instruction input
    output reg [5:0] opcode,    // Opcode field
    output reg [4:0] rs, rt, rd,// Register fields
    output reg [4:0] shamt,     // Shift amount field (for shifts)
    output reg [5:0] funct,     // Function code (for R-type)
    output reg [15:0] imm,      // Immediate value (for I-type)
    output reg [25:0] jumpAddr, // Jump address (for J-type)
    output reg [31:0] signExtImm, // Sign-extended immediate
    output reg [31:0] pc_new_jump_location
);

    always @(*) begin
        // Extract instruction fields
        opcode   = instruction[31:26];  // Opcode
        rs       = instruction[25:21];  // Source register 1
        rt       = instruction[20:16];  // Source register 2
        rd       = instruction[15:11];  // Destination register (R-type only)
        shamt    = instruction[10:6];   // Shift amount (R-type only)
        funct    = instruction[5:0];    // Function code (R-type only)
        imm      = instruction[15:0];   // Immediate value (I-type)
        jumpAddr = instruction[25:0];   // Jump address (J-type)

        // Sign-extend immediate value for I-type instructions
        signExtImm = {{16{instruction[15]}}, instruction[15:0]};
 
    end

endmodule
