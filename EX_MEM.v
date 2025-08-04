`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/19/2025 12:45:14 AM
// Design Name: 
// Module Name: EX_MEM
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


module EX_MEM (
    input clk, reset,                     // Clock & Reset signals
    input [31:0] aluResult_in,            // ALU computation result
    input [31:0] regData2_in,             // Value to be written to memory (for store instructions)
    input [4:0] rt_in, rd_in,             // Register addresses
    input mem_to_reg_in,
    input regWrite_in, memRead_in, memWrite_in, // Control signals
    input [31:0] pc_in,
    output reg [31:0] aluResult_out,      // ALU result for MEM stage
    output reg [31:0] regData2_out,       // Data for memory write
    output reg [4:0] rt_out, rd_out,      // Register addresses
    output reg regWrite_out, memRead_out, memWrite_out, // Control signals
    output reg mem_to_reg_out,
    output reg [31:0] pc_out_EXMEM
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            aluResult_out  <= 32'b0;
            regData2_out   <= 32'b0;
            rt_out         <= 5'b0;
            rd_out         <= 5'b0;
            regWrite_out   <= 0;
            memRead_out    <= 0;
            memWrite_out   <= 0;
            mem_to_reg_out <= 0;
            pc_out_EXMEM <= 32'b0;
        end else begin
            aluResult_out  <= aluResult_in;
            regData2_out   <= regData2_in;
            rt_out         <= rt_in;
            rd_out         <= rd_in;
            regWrite_out   <= regWrite_in;
            memRead_out    <= memRead_in;
            memWrite_out   <= memWrite_in;
            mem_to_reg_out <= mem_to_reg_in;
            pc_out_EXMEM <= pc_in;
        end
    end

endmodule
