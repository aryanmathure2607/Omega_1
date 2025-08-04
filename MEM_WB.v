`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/19/2025 12:47:44 AM
// Design Name: 
// Module Name: MEM_WB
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


module MEM_WB (
    input clk, reset,                     // Clock & Reset signals
    input [31:0] memReadData_in,          // Data read from memory (for lw)
    input [31:0] aluResult_in,            // ALU result (for R-type and addi)
    input [4:0] rd_in,                    // Destination register address
    input regWrite_in, memToReg_in,       // Control signals
    output reg [31:0] memReadData_out,    // Data read from memory for WB stage
    output reg [31:0] aluResult_out,      // ALU result for WB stage
    output reg [4:0] rd_out,              // Destination register address
    output reg regWrite_out, memToReg_out // Control signals
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            memReadData_out  <= 32'b0;
            aluResult_out    <= 32'b0;
            rd_out           <= 5'b0;
            regWrite_out     <= 0;
            memToReg_out     <= 0;
        end else begin
            memReadData_out  <= memReadData_in;
            aluResult_out    <= aluResult_in;
            rd_out           <= rd_in;
            regWrite_out     <= regWrite_in;
            memToReg_out     <= memToReg_in;
        end
    end

endmodule
