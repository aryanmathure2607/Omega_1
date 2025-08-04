`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:10:16 PM
// Design Name: 
// Module Name: register_file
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

module register_file(
    input [4:0] read_reg_num_1,
    input [4:0] read_reg_num_2,
    input [4:0] write_reg_num,
    input [31:0] write_data,
    output [31:0] read_data_1,
    output [31:0] read_data_2,
    input reg_write,
    //input clk,
    input preload,
    input reset
    );
    
    reg [31:0] RegMemory [31:0];  // 32 registers of 32-bit each
    integer i;

    assign read_data_1 = RegMemory[read_reg_num_1];
    assign read_data_2 = RegMemory[read_reg_num_2];
    
    always @ (*) begin
        if(reg_write) begin
            RegMemory[write_reg_num] = write_data; 
        end
    end
    
    always @(*) begin
        if (preload) begin
            for (i = 0; i < 32; i = i + 1) begin
                RegMemory[i] = i; // Each register holds its own index
            end
        end
    end
    
endmodule