`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:32:35 PM
// Design Name: 
// Module Name: IF_ID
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


module IF_ID (
    input clk, reset,    
    input branch_reset,           // Clock & Reset signals
    input [31:0] instr_in,          // Instruction fetched from memory
    input [31:0] pc_IFID,
    //input [31:0] pc_in,             // PC + 4 from fetch stage
    output reg [31:0] pc_IFID_out,
    output reg [31:0] instr_out    // Instruction for decode stage
    //output reg [31:0] pc_out        // PC for decode stage
);
    always @(posedge clk) begin
        if(branch_reset == 1'b1) begin
            instr_out <= 32'b0;
            pc_IFID_out <= 32'b0;
        end
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            instr_out <= 32'b0;
            pc_IFID_out <= 32'b0;
            //pc_out <= 32'b0;
        end else begin
            instr_out <= instr_in;
            pc_IFID_out <= pc_IFID;
            //pc_out <= pc_in;
        end
    end

endmodule

