`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/05/2025 12:40:31 PM
// Design Name: 
// Module Name: MUX_RR_RD_RS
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


module MUX_RR_RD_RS(
    input [4:0] rd,
    input [4:0] rs,
    input [4:0] rt,
    input [1:0] ctrl_mux_rr,
    output reg [4:0] rd_final
    );
    
    always @(*) begin
       case(ctrl_mux_rr)
            2'b00: rd_final = rd;
            2'b01: rd_final = rs;
            2'b10: rd_final = rt;
            default: rd_final = 0;
       endcase
    end
endmodule
