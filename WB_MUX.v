`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/01/2025 10:19:45 PM
// Design Name: 
// Module Name: WB_MUX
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


module WB_MUX(
    input [31:0] data_read,
    input [31:0] address_to_store,
    input WBSRC,
    output reg [31:0] data_out
    );
    
    always @(*) begin
    if(WBSRC == 1'b1) begin
        data_out = data_read;
    end 
    else begin 
        data_out = address_to_store;
    end
    end
endmodule
