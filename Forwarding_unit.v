`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 06:06:51 PM
// Design Name: 
// Module Name: Forwarding_unit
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


module forwarding_unit (
    input [4:0] rs1, rs2,                 // source registers of instruction in EX
    input [4:0] ex_mem_rd, mem_wb_rd,     // destination registers in EX/MEM and MEM/WB
    input ex_mem_reg_write, mem_wb_reg_write,
    output reg [1:0] forward_a, forward_b
);

always @(*) begin
    // Default: take from RR stage
    forward_a = 2'b00;
    forward_b = 2'b00;

    // Forward to RS1
    if (ex_mem_reg_write && (ex_mem_rd != 0) && (ex_mem_rd == rs1)) begin
        forward_a = 2'b01; // from EX/MEM
    end
    else if (mem_wb_reg_write && (mem_wb_rd != 0) && (mem_wb_rd == rs1)) begin
        forward_a = 2'b10; // from MEM/WB
    end

    // Forward to RS2
    if (ex_mem_reg_write && (ex_mem_rd != 0) && (ex_mem_rd == rs2)) begin
        forward_b = 2'b01; // from EX/MEM
    end
    else if (mem_wb_reg_write && (mem_wb_rd != 0) && (mem_wb_rd == rs2)) begin
        forward_b = 2'b10; // from MEM/WB
    end
end

endmodule
