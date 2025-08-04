`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 11:07:40 PM
// Design Name: 
// Module Name: Control_Unit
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

module control_unit (
    input [5:0] opcode,  // Instruction opcode (bits 6-0)
    input [5:0] funct,
    output reg reg_write,
    output reg alu_src,
    output reg mem_write,
    output reg mem_read,
    output reg mem_to_reg,
    output reg branch,
    output reg [3:0] alu_op,
    output reg [1:0] rs_dest
      // ALU operation selector
);

    always @(*) begin
        // Default values (NOP operation)
        reg_write = 0;
        alu_src = 0;
        mem_write = 0;
        mem_read = 0;
        mem_to_reg = 0;
        branch = 0;
        alu_op = 4'b0000;
        rs_dest = 0;

        case (opcode)
            6'b000000: begin // R-Type (ADD, SUB, AND, OR, etc.)
                reg_write = 1;
                alu_src = 0;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0;
                branch = 0;
                rs_dest = 0;
                if(funct == 6'b100000) begin
                    alu_op = 4'b0010;
                end
                else if(funct == 6'b100100)begin
                    alu_op = 4'b0000;
                end 
                else if(funct == 6'b100101) begin
                    alu_op = 4'b0001;
                end
                else if(funct == 6'b100010)begin
                    alu_op = 4'b0100;
                end
                else if(funct == 6'b001110)begin
                    alu_op = 4'b0111;
                end
                //alu_op = 4'b0010; // ALU determines based on funct3/funct7
            end

            6'b001000: begin // I-Type (ADDI)
                reg_write = 1;
                alu_src = 1;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0;
                branch = 0;
                rs_dest = 2'b10;
                alu_op = 4'b0010; // ALU determines based on funct3
            end
            
            6'b001100: begin // I-Type (ANDI)
                reg_write = 1;
                alu_src = 1;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0;
                branch = 0;
                rs_dest = 2'b10;
                alu_op = 4'b0000; // ALU determines based on funct3
            end
            
            6'b001110: begin
                reg_write = 1;
                alu_src = 1;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0;
                branch = 0;
                rs_dest = 2'b10;
                alu_op = 4'b0111;
            end 

            6'b100011: begin // Load (LW)
                reg_write = 1;
                alu_src = 1;
                mem_write = 0;
                mem_read = 1;
                mem_to_reg = 1;
                branch = 0;
                rs_dest = 2'b01;
                alu_op = 4'b0010; // Load uses ADD to compute address
            end
            
            
            
            

            6'b101011: begin // Store (SW)
                reg_write = 0;
                alu_src = 1;
                mem_write = 1;
                mem_read = 0;
                mem_to_reg = 0; // Not needed
                branch = 0;
                rs_dest = 0;
                alu_op = 4'b0010; // Store uses ADD to compute address
            end

            6'b000010: begin // Branch (BEQ, BNE, etc.)
                reg_write = 0;
                alu_src = 0;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0; // Not needed
                branch = 1;
                rs_dest = 0;
                alu_op = 4'b0110; // ALU does subtraction for branch comparison
            end
            
            default: begin
                // Default case ensures no accidental operations
                reg_write = 0;
                alu_src = 0;
                mem_write = 0;
                mem_read = 0;
                mem_to_reg = 0;
                branch = 0;
                alu_op = 4'b0000;
            end
        endcase
    end
endmodule

