`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 04:41:35 PM
// Design Name: 
// Module Name: ALU_Sourcce_Control_MUX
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


module ALU_Sourcce_Control_MUX(
    input ALUSRC,
    input [31:0] register_data,
    input [31:0] immediate_data,
    output reg [31:0] mux_result
    );
    
    always @(*) begin
        if(ALUSRC == 1'b0)begin
            mux_result = register_data;
        end
        else begin
            mux_result = immediate_data;
        end
    end
endmodule
