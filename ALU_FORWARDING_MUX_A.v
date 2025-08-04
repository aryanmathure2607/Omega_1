`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/06/2025 06:26:10 PM
// Design Name: 
// Module Name: ALU_FORWARDING_MUX_A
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


module ALU_FORWARDING_MUX_A(
    input [31:0] from_rr,       // data from RR stage (reg file)
    input [31:0] from_ex_mem,   // data forwarded from EX/MEM
    input [31:0] from_mem_wb,   // data forwarded from MEM/WB
    input [1:0] sel,            // select signal from forwarding unit
    output reg [31:0] out       // final operand for ALU
    );
    
        always @(*) begin
        case (sel)
            2'b00: out = from_rr;
            2'b01: out = from_ex_mem;
            2'b10: out = from_mem_wb;
            default: out = from_rr; // safe fallback
        endcase
    end
    
endmodule
