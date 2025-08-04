`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 10:49:30 PM
// Design Name: 
// Module Name: Instruction_Memory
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


module Instruction_Memory(
    input [7:0] PC,
    input reset,
    output [31:0] Instruction_Code
    );

    reg [7:0] Mem [256:0]; // Byte addressable memory

    // For normal memory read we use the following statement
    assign Instruction_Code = {Mem[PC],Mem[PC+1],Mem[PC+2],Mem[PC+3]};

    // Reads instruction code specified by PC // BigEndian

    // Handling reset condition
    always @(reset)
    begin
        if (reset == 0) // If reset is equal to logic 0
        begin
       
       
    //TESTING LW AND SW   
           
  //  Mem[0]  = 8'b10101101; 
  //  Mem[1]  = 8'b00001001; 
  //  Mem[2]  = 8'b00000000; 
  //  Mem[3]  = 8'b00000100; 
    
  //  Mem[4]  = 8'b00000000;
  //  Mem[5]  = 8'b00000000; 
   // Mem[6]  = 8'b00000000; 
    //Mem[7]  = 8'b00000000; 
    
    //Mem[8]  = 8'b10001101;
   // Mem[9]  = 8'b00001010;
   // Mem[10]  = 8'b00000000;
  //  Mem[11]  = 8'b00000100;

    
    
    // ADDI instruction TEST 

       //Mem[0]  = 8'b00100000; 
       //Mem[1]  = 8'b01000101; 
       //Mem[2]  = 8'b00000000; 
       //Mem[3]  = 8'b00001011; 
   
   //ADD INSTRUCTION TEST
       //Mem[0]  = 8'b00000001; 
       //Mem[1]  = 8'b00001001; 
       //Mem[2]  = 8'b01010000; 
       //Mem[3]  = 8'b00100000; 

  //AND INSTRUCTION TEST
       //Mem[0]  = 8'b00000000; 
       //Mem[1]  = 8'b01000101; 
       //Mem[2]  = 8'b01010000; 
       //Mem[3]  = 8'b00100100; 
      
       
  //BRANCH TEST   
       //Mem[0]  = 8'b00001000; 
       //Mem[1]  = 8'b00000000; 
       //Mem[2]  = 8'b00000000; 
       //Mem[3]  = 8'b00000100; 
       
       //Mem[16]  = 8'b00000000; 
       //Mem[17]  = 8'b01000101; 
       //Mem[18]  = 8'b01010000; 
       //Mem[19]  = 8'b00100100;
       
  //Forwarding Test --> ADD+FORWARDING       
  //add  $t2, $t0, $t1
  //add  $t3, $t2, $t0
  
       //Mem[0]  = 8'b00000000; 
       //Mem[1]  = 8'b00000001; 
       //Mem[2]  = 8'b00010000; 
       //Mem[3]  = 8'b00100000; 
       
       //Mem[4]  = 8'b00000000; 
       //Mem[5]  = 8'b01000000; 
       //Mem[6]  = 8'b00011000; 
       //Mem[7]  = 8'b00100000;
       
//FORWARDING TEST ---> LOAD + ADD
       
       //Mem[0]  = 8'b10001100; 
       //Mem[1]  = 8'b01001111; 
       //Mem[2]  = 8'b00000000; 
       //Mem[3]  = 8'b00000000; 
       
       //Mem[4]  = 8'b00100000; 
       //Mem[5]  = 8'b00000100; 
       //Mem[6]  = 8'b00000000; 
       //Mem[7]  = 8'b00000000;
       
       //Mem[8]  = 8'b00000000; 
       //Mem[9]  = 8'b01000011; 
       //Mem[10]  = 8'b00100000; 
       //Mem[11]  = 8'b00100000;
       
       
//PROJECT 3 odd program 

//00111
//00110
//00110


        
       Mem[0] = 8'b00100000;
       Mem[1] = 8'b00100010;
        Mem[2] = 8'b00000000;
        Mem[3] = 8'b00001010;
        
        Mem[4] = 8'b00100000;
        Mem[5] = 8'b10000011;
        Mem[6] = 8'b00000000;
        Mem[7] = 8'b00000101;
        
        Mem[8] = 8'b00000000;
        Mem[9] = 8'b11000001;
        Mem[10] = 8'b00111000;
        Mem[11] = 8'b00100000;
        
        Mem[12] = 8'b00000000;
        Mem[13] = 8'b11101000;
        Mem[14] = 8'b01011000;
        Mem[15] = 8'b00100100;
        
        Mem[16] = 8'b10001101;
        Mem[17] = 8'b10000011;
        Mem[18] = 8'b00000000;
        Mem[19] = 8'b00001010;
        
        
        
        
        //Mem[0] = 8'b10001100;
        //Mem[1] = 8'b00100010;
        //Mem[2] = 8'b00000000;
        //Mem[3] = 8'b00001010;
       
        //Mem[4] = 8'b10101100;
        //Mem[5] = 8'b00100011;
        //Mem[6] = 8'b00000000;
        //Mem[7] = 8'b00000101;
       
       //or r2,r5,r3

//00000000
//10100011
//00010000
//00100101


        //Mem[8] = 8'b00000000;
        //Mem[9] = 8'b10100011;
        //Mem[10] = 8'b00010000;
        //Mem[11] = 8'b00100101;
       
//or r1,r6,r7

//00000000
//11000111
//00001000
//00100101
        //Mem[12] = 8'b00000000;
        //Mem[13] = 8'b11000111;
        //Mem[14] = 8'b00001000;
        //Mem[15] = 8'b00100101;
       
       
       
        //Mem[16] = 8'b00110000;
        //Mem[17] = 8'b00100011;
        //Mem[18] = 8'b00000000;
        //Mem[19] = 8'b00001010;
        
        //ASSIGNMENT 2 odd 
   ///     
   /*
        //Instruction 1: lw R1, 12(R11)
    Mem[0]  = 8'b10001100;
    Mem[1]  = 8'b00101011;
    Mem[2]  = 8'b00000000;
    Mem[3]  = 8'b00001100;

    // Instruction 2: xori R3, R8, #8
    Mem[4]  = 8'b00111001; // MSB
    Mem[5]  = 8'b00000011;
    Mem[6]  = 8'b00000000;
    Mem[7]  = 8'b00001000; // LSB

    // Instruction 3: sub R2, R1, R7
    Mem[8]  = 8'b00000000; // MSB
    Mem[9]  = 8'b00100111;
    Mem[10] = 8'b00010000;
    Mem[11] = 8'b00100010; // LSB

    // Instruction 4: j L1
    Mem[12] = 8'b00001000; // MSB
    Mem[13] = 8'b00000000;
    Mem[14] = 8'b00000000;
    Mem[15] = 8'b00000100; // LSB
   
    //Instruction 5: sub R6, R6, R6
    Mem[16] = 8'b00000000; // MSB
    Mem[17] = 8'b11000110;
    Mem[18] = 8'b00110000;
    Mem[19] = 8'b00100010; // LSB
   
    //Instruction 6: sub R4, R3, R5
    Mem[20] = 8'b00000000; // MSB
    Mem[21] = 8'b01100101;
    Mem[22] = 8'b00100000;
    Mem[23] = 8'b00100010; // LSB
       
*/
    end
    end

endmodule






