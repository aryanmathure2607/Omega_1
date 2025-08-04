`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/19/2025 12:41:01 AM
// Design Name: 
// Module Name: ID_RR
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


module ID_RR (
    input clk, reset,                    
    //input [4:0] read_data_1_in,            // Data from Register File (rs1)
    //input [4:0] read_data_2_in,            // Data from Register File (rs2)
    //input [4:0] rd_in,                      // Destination Register (write register)
    input [5:0] opcode,    // Opcode field
    input [4:0] rs, 
    input [4:0] rt, 
    input [4:0] rd,// Register fields
    input [4:0] shamt,     // Shift amount field (for shifts)
    input [5:0] funct,     // Function code (for R-type)
    input [15:0] imm,      // Immediate value (for I-type)
    input [25:0] jumpAddr, // Jump address (for J-type)
    input [31:0] signExtImm, // Sign-extended immediate
    input [31:0] pc_in,
    
    
    // Control Signals
    input reg_write_in,                    // Register Write Enable
    input mem_read_in,                     // Memory Read Enable
    input mem_write_in,                    // Memory Write Enable
    input alu_src_in,                      // ALU Source MUX control
    input [3:0] alu_op_in,                 // ALU Operation control
    input mem_to_reg_in,                   // Selects data source for write-back
    input [1:0] rs_dest,

    // Outputs
    //output reg [4:0] read_data_1_out,
    //output reg [4:0] read_data_2_out,
    //output reg [4:0] rd_out,
    output reg [5:0] opcode_out,    // Opcode field
    output reg [4:0] rs_out, rt_out, rd_out,// Register fields
    output reg [4:0] shamt_out,     // Shift amount field (for shifts)
    output reg [5:0] funct_out,     // Function code (for R-type)
    output reg [15:0] imm_out,      // Immediate value (for I-type)
    output reg [25:0] jumpAddr_out, // Jump address (for J-type)
    output reg [31:0] signExtImm_out, // Sign-extended immediate
    output reg [31:0] pc_out,

    // Control Signals Outputs
    output reg reg_write_out,
    output reg mem_read_out,
    output reg mem_write_out,
    output reg alu_src_out,
    output reg [3:0] alu_op_out,
    output reg mem_to_reg_out,
    output reg [1:0] rs_dest_out_IDRR
    
    
    //BREAKPOINT :- StOPED HERE COPY THIS FUNCTION TO THE DATAPATH AND REWIRE
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            //read_data_1_out <= 32'b0;
            //read_data_2_out <= 32'b0;
            rs_out <= 4'b0;
            rt_out <= 4'b0;
            rd_out <= 5'b0;
            opcode_out <= 5'b0;
            shamt_out <= 4'b0;
            funct_out <= 5'b0;
            imm_out <= 15'b0;
            jumpAddr_out <= 25'b0;
            signExtImm_out <= 31'b0;
            
            reg_write_out <= 0;
            mem_read_out <= 0;
            mem_write_out <= 0;
            alu_src_out <= 0;
            alu_op_out <= 4'b0;
            mem_to_reg_out <= 0;
            pc_out <= 0;
            rs_dest_out_IDRR <= 0;
        end else begin
            //read_data_1_out <= read_data_1_in;
            //read_data_2_out <= read_data_2_in;
            //rd_out <= rd_in;
            rs_out <= rs;
            rt_out <= rt;
            rd_out <= rd;
            opcode_out <= opcode;
            shamt_out <= shamt;
            funct_out <= funct;
            imm_out <= imm;
            jumpAddr_out <= jumpAddr;
            signExtImm_out <= signExtImm;
            reg_write_out <= reg_write_in;
            mem_read_out <= mem_read_in;
            mem_write_out <= mem_write_in;
            alu_src_out <= alu_src_in;
            alu_op_out <= alu_op_in;
            mem_to_reg_out <= mem_to_reg_in;
            pc_out <= pc_in;
            rs_dest_out_IDRR <= rs_dest;
        end
    end

endmodule


