`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/19/2025 12:43:46 AM
// Design Name: 
// Module Name: RR_EX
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


module RR_EX (
    input clk, reset,                     // Clock & Reset signals
    //input [31:0] pc_in,                    // Program Counter value
    input [31:0] regData1_in, regData2_in, // Register read values
    //input [4:0] rs_in, rt_in, rd_in,       // Register addresses
    input [31:0] signExtImm_in,            // Sign-extended immediate value
    input [5:0] opcode_in, funct_in,       // Opcode & Function code
    input [4:0] shamt_in,                  // Shift amount
    input regWrite_in, memRead_in, memWrite_in, aluSrc_in, // Control signals
    input mem_to_reg_in,
    input [3:0] aluOp_in,                  // ALU Operation control
    //output reg [31:0] pc_out,               // PC value for EX stage
    input [31:0] pc_in,
    input [4:0] rs_in,
    input [4:0] rt_in,
    input [4:0] rd_in,
    
    output reg [31:0] regData1_out, regData2_out, // Register values
    output reg [4:0] rs_out, rt_out, rd_out, // Register addresses
    output reg [31:0] signExtImm_out,       // Sign-extended immediate value
    output reg [5:0] opcode_out, funct_out, // Opcode & Function code
    output reg [4:0] shamt_out,             // Shift amount
    output reg regWrite_out, memRead_out, memWrite_out, aluSrc_out, // Control signals
    output reg [3:0] aluOp_out,
    output reg mem_to_reg_out,   
    output reg [31:0] pc_out   // ALU Operation control
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            pc_out        <= 32'b0;
            regData1_out  <= 32'b0;
            regData2_out  <= 32'b0;
            rs_out        <= 5'b0;
            rt_out        <= 5'b0;
            rd_out        <= 5'b0;
            signExtImm_out <= 32'b0;
            opcode_out    <= 6'b0;
            funct_out     <= 6'b0;
            shamt_out     <= 5'b0;
            regWrite_out  <= 0;
            memRead_out   <= 0;
            memWrite_out  <= 0;
            aluSrc_out    <= 0;
            aluOp_out     <= 4'b0;
            mem_to_reg_out <= 1'b0;
        end else begin
            pc_out        <= pc_in;
            regData1_out  <= regData1_in;
            regData2_out  <= regData2_in;
            rs_out        <= rs_in;
            rt_out        <= rt_in;
            rd_out        <= rd_in;
            signExtImm_out <= signExtImm_in;
            opcode_out    <= opcode_in;
            funct_out     <= funct_in;
            shamt_out     <= shamt_in;
            regWrite_out  <= regWrite_in;
            memRead_out   <= memRead_in;
            memWrite_out  <= memWrite_in;
            aluSrc_out    <= aluSrc_in;
            aluOp_out     <= aluOp_in;
            mem_to_reg_out <= mem_to_reg_in;
        end
    end

endmodule
