`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:50:49 PM
// Design Name: 
// Module Name: ALU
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



module ALU (
    input [31:0] a,
    input [31:0] b,
    input [3:0] ctr_line,
    //input [31:0] imm_data,
    output reg [31:0] alu_result,
    output reg zero
);


    
   // wire [31:0] result_right_shift = a >> shamt;
   // wire [31:0] result_left_shift = a << shamt;
    
    
    
    always @(*) begin
        case (ctr_line)
            4'b0000: alu_result = a & b;                // AND operation
            4'b0001: alu_result = a | b;                // OR operation
            4'b0010: alu_result = a + b;                // Addition
            4'b0100: alu_result = a - b;
            4'b0111: alu_result = a^b;               // Subtraction
            4'b1000: zero = (a < b) ? 0 : 1;            // Set on Less Than (SLT)
            //4'b1111: alu_result = result_left_shift;    //SSL
            //4'b1110: alu_result = result_right_shift;   //SRL                       
            default: alu_result = 32'b0;                // Default case
        endcase
        zero = (alu_result == 32'b0); // Set zero flag
    end
endmodule
