`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:57:01 PM
// Design Name: 
// Module Name: memory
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


module memory(
    input clk,                // Clock signal for synchronous write
    input reset,              // Reset signal to initialize memory
    input memWrite,           // Control signal for writing data
    input memRead,            // Control signal for reading data
    input [31:0] address,     // Memory address
    input [31:0] writeData,   // Data to be written
    output reg [31:0] readData // Data read from memory
    );
    
    
    // Define memory as an array of 256 bytes (8-bit memory cells)
    reg [7:0] memory [0:256];

    // Memory initialization
    integer i;
    always @(posedge reset) begin
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 8'd0;  // Initialize all memory locations to zero
        memory[13] = 8'd96;
        // Initialize DMEM[10] to 96 in big-endian format (storing 32-bit word)
       // memory[0]  = 8'hDE; memory[1]  = 8'hAD; memory[2]  = 8'hBE; memory[3]  = 8'hEF;  // 0xDEADBEEF
        //memory[4]  = 8'hCA; memory[5]  = 8'hFE; memory[6]  = 8'hBA; memory[7]  = 8'hBE;  // 0xCAFEBABE
       // memory[8]  = 8'h00; memory[9]  = 8'h00; memory[10] = 8'd96; memory[11] = 8'h00;  // 0x12345678
        //memory[12] = 8'h00; memory[13] = 8'h00; memory[14] = 8'hCC; memory[15] = 8'hDD;  // 0xAABBCCDD
      // Least significant byte at highest address (big-endian)
    end

    // Read operation (asynchronous)
    always @(*) begin
        if (memRead) begin
            readData = {memory[address], memory[address+1], memory[address+2], memory[address+3]};
        end else begin
            readData = 32'b0;
        end
    end

    // Write operation (synchronous)
    always @(posedge clk) begin
        if (memWrite) begin
            memory[address]   <= writeData[31:24];
            memory[address+1] <= writeData[23:16];
            memory[address+2] <= writeData[15:8];
            memory[address+3] <= writeData[7:0];
        end
    end
endmodule
