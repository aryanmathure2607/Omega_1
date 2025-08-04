`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/18/2025 11:30:13 PM
// Design Name: 
// Module Name: OMEGA_datapath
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


module OMEGA_datapath(
    input clk,
    input reset,
    input preload
    );
    wire [7:0] PC_out;
    wire [31:0] Instruction_Code;
    wire [31:0] Instruction_Code_IFID;
    wire [5:0] opcode;    // Opcode field
    wire [4:0] rs, rt, rd;// Register fields
    wire [4:0] shamt;     // Shift amount field (for shifts)
    wire [5:0] funct;     // Function code (for R-type)
    wire [15:0] imm;      // Immediate value (for I-type)
    wire [25:0] jumpAddr; // Jump address (for J-type)
    wire [31:0] signExtImm; // Sign-extended immediate
    //----------------
    wire [31:0] Instruction_Code_IFID_IDRR;
    wire [5:0] opcode_IDRR;    // Opcode field
    wire [4:0] rs_IDRR, rt_IDRR, rd_IDRR;// Register fields
    wire [4:0] shamt_IDRR;     // Shift amount field (for shifts)
    wire [5:0] funct_IDRR;     // Function code (for R-type)
    wire [15:0] imm_IDRR;      // Immediate value (for I-type)
    wire [25:0] jumpAddr_IDRR; // Jump address (for J-type)
    wire [31:0] signExtImm_IDRR; // Sign-extended immediate
    //----------------
    
    //RR Stage regs
    wire [31:0] write_data_input_rr_stage;
    wire [31:0] reg_data_1;
    wire [31:0] reg_data_2;
    reg test = 1'b0;
    
    MUX_IF MUX_PC_UUT(
    .pc_one(pc_add_4_out),
    .pc_two(pc_jump_new_addr_decode),
    .branch_ctrl(branch_out_mux_ctrl),
    .pc_out(pc_out_mux_ifstage)
    );
    
    PC PC_UUT(
    .clk(clk),
    .rst(reset),
    .pc_in(pc_out_mux_ifstage),    // Reset signal
    .pc_out(pc_out_final) // Current PC value
);
    
    wire [31:0] pc_out_final;
    wire [31:0] pc_out_mux_ifstage;
    wire [31:0] pc_add_4_out;
    
    ADD_4_PC ADD_4_PC_DATAPATH(
    .PC(pc_out_final),
    .PC_OUT(pc_add_4_out)
    );
    
    wire [31:0] pc_in_IFID;
    
    //Instructin Fetch Unit
    
    Instruction_fetch instr_fetch(
    .PC(pc_out_final),
    .reset(reset),
    .Instruction_Code(Instruction_Code)
    );
     
     wire [31:0] pc_in_IDRR;
     wire [31:0] pc_out_IFID;
     
     //IF/ID pipeline

     IF_ID IF_ID_UUT(
    .clk(clk), 
    .reset(reset),               // Clock & Reset signals
    .instr_in(Instruction_Code),          // Instruction fetched from memory
    .branch_reset(branch_out_mux_ctrl),
    .pc_IFID(pc_add_4_out),
    .pc_IFID_out(pc_out_IFID),
    .instr_out(Instruction_Code_IFID)    // Instruction for decode stage
);
     
     wire [31:0] pc_in_ID_RR;
     wire [31:0] pc_jump_new_addr_decode;
     
     //Decode- jump to new address 
     
    DECODE_JMP_NEW_ADDR DECODE_JMP_NEW_ADDR(
    .pc_in(pc_out_IFID),
    .target_addr(jumpAddr),
    .branch_mux_ctrl(branch),
    .pc_jump_out(pc_jump_new_addr_decode),
    .branch_out_mux_ctrl(branch_out_mux_ctrl)
    );
    
    wire branch_out_mux_ctrl;
     
     //Decode Unit
    decode_unit decode_unit_uut(
    .instruction(Instruction_Code_IFID),   // 32-bit instruction input
    .opcode(opcode),    // Opcode field
    .rs(rs), 
    .rt(rt), 
    .rd(rd),// Register fields
    .shamt(shamt),     // Shift amount field (for shifts)
    .funct(funct),     // Function code (for R-type)
    .imm(imm),      // Immediate value (for I-type)
    .jumpAddr(jumpAddr), // Jump address (for J-type)
    .signExtImm(signExtImm) // Sign-extended immediate
    );
    
    wire reg_write;
    wire alu_src;
    wire mem_write;
    wire mem_read;
    wire mem_to_reg;
    wire branch;
    wire [3:0] alu_op;
    wire [1:0] rs_dest;
    
    
    //CONTROL UNIT
    
    control_unit control_unit_uut(
    .opcode(opcode),  // Instruction opcode (bits 6-0)
    .funct(funct),
    .reg_write(reg_write),
    .alu_src(alu_src),
    .mem_write(mem_write),
    .mem_read(mem_read),
    .mem_to_reg(mem_to_reg),
    .branch(branch),
    .alu_op(alu_op),
    .rs_dest(rs_dest)
      // ALU operation selector
);
    
    
    wire [31:0] pc_in_RREX;
    
    //ID/RR Pipeline stage
ID_RR ID_RR_UUT(
    .clk(clk), 
    .reset(reset),                    
    //.read_data_1_in(rs),            // Data from Register File (rs1)
    //.read_data_2_in(rt),            // Data from Register File (rs2)
    //.rd_in(rd),                      // Destination Register (write register)
    .opcode(opcode),
    .pc_in(pc_in_IDRR),    // Opcode field
    .rs(rs), 
    .rt(rt), 
    .rd(rd),// Register fields
    .shamt(shamt),     // Shift amount field (for shifts)
    .funct(funct),     // Function code (for R-type)
    .imm(imm),      // Immediate value (for I-type)
    .jumpAddr(jumpAddr), // Jump address (for J-type)
    .signExtImm(signExtImm), // Sign-extended immediate
    
    
    
    // Control Signals
    .reg_write_in(reg_write),                    // Register Write Enable
    .mem_read_in(mem_read),                     // Memory Read Enable
    .mem_write_in(mem_write),
    .pc_out(pc_in_RREX),                    // Memory Write Enable
    .alu_src_in(alu_src),                      // ALU Source MUX control
    .alu_op_in(alu_op),                 // ALU Operation control
    .mem_to_reg_in(mem_to_reg),                   // Selects data source for write-back
    .rs_dest(rs_dest),

    // Outputs
    .opcode_out(opcode_IDRR),    // Opcode field
    .rs_out(rs_IDRR), 
    .rt_out(rt_IDRR), 
    .rd_out(rd_IDRR),// Register fields
    .shamt_out(shamt_IDRR),     // Shift amount field (for shifts)
    .funct_out(funct_IDRR),     // Function code (for R-type)
    .imm_out(imm_IDRR),      // Immediate value (for I-type)
    .jumpAddr_out(jumpAddr_IDRR), // Jump address (for J-type)
    .signExtImm_out(signExtImm_IDRR), // Sign-extended immediate
    // Control Signals Outputs
    .reg_write_out(reg_write_out_IDRR),
    .mem_read_out(mem_read_out_IDRR),
    .mem_write_out(mem_write_out_IDRR),
    .alu_src_out(alu_src_out_IDRR),
    .alu_op_out(alu_op_out_IDRR),
    .mem_to_reg_out(mem_to_reg_out_IDRR),
    .rs_dest_out_IDRR(rs_dest_out_IDRR)

);


    wire [1:0] rs_dest_out_IDRR;
    wire reg_write_out_IDRR;
    wire mem_read_out_IDRR;
    wire mem_write_out_IDRR;
    wire alu_src_out_IDRR;
    wire [3:0] alu_op_out_IDRR;
    wire mem_to_reg_out_IDRR;
    wire [4:0] rd_final_mux_out;

MUX_RR_RD_RS MUX_RR_RD_RS_MUX(
    .rd(rd_IDRR),
    .rs(rs_IDRR),
    .rt(rt_IDRR),
    .ctrl_mux_rr(rs_dest_out_IDRR),
    .rd_final(rd_final_mux_out)
    );

register_file reguster_file_uut(
    .read_reg_num_1(rs_IDRR),
    .read_reg_num_2(rt_IDRR),
    .write_reg_num(rd_out_MEMWB),
    .write_data(write_data_input_rr_stage),
    .read_data_1(reg_data_1),
    .read_data_2(reg_data_2),
    .reg_write(regWrite_out_MEMWB),
   // input clk,
    .preload(preload),
    .reset(reset)
    );
    
    
    wire [31:0] regData_out_RREX;
    wire [31:0] regData1_out_RREX, regData2_out_RREX; // Register values
    wire [31:0] signExtImm_out_RREX;       // Sign-extended immediate value
    wire [5:0] opcode_out_RREX, funct_out_RREX; // Opcode & Function code
    wire [4:0] shamt_out_RREX;             // Shift amount
    wire regWrite_out_RREX, memRead_out_RREX, memWrite_out_RREX, aluSrc_out_RREX; // Control signals
    wire [3:0] aluOp_out_RREX;
    wire [4:0] rs_out_RREX, rt_out_RREX, rd_out_RREX;
    wire [31:0] pc_out_RREX;
    
    RR_EX RR_EX_UUT(
    .clk(clk), 
    .reset(reset),                     // Clock & Reset signals
    .pc_in(pc_in_RREX),                    // Program Counter value
    .regData1_in(reg_data_1), 
    .regData2_in(reg_data_2), // Register read values
    .rs_in(rs_IDRR), 
    .rt_in(rt_IDRR), 
    .rd_in(rd_final_mux_out),       // Register addresses
    .signExtImm_in(signExtImm_IDRR),            // Sign-extended immediate value
    .opcode_in(opcode_IDRR), 
    .funct_in(funct_IDRR),       // Opcode & Function code
    .shamt_in(shamt_IDRR),                  // Shift amount
    .regWrite_in(reg_write_out_IDRR), 
    .memRead_in(mem_read_out_IDRR), 
    .memWrite_in(mem_write_out_IDRR), 
    .aluSrc_in(alu_src_out_IDRR), // Control signals
    .aluOp_in(alu_op_out_IDRR),   
    .mem_to_reg_in(mem_to_reg_out_IDRR),               // ALU Operation control
    .pc_out(pc_out_RREX),               // PC value for EX stage
    .regData1_out(regData1_out_RREX), 
    .regData2_out(regData2_out_RREX), // Register values
    .rs_out(rs_out_RREX), 
    .rt_out(rt_out_RREX), 
    .rd_out(rd_out_RREX), // Register addresses
    .signExtImm_out(signExtImm_out_RREX),       // Sign-extended immediate value
    .opcode_out(opcode_out_RREX), 
    .funct_out(funct_out_RREX), // Opcode & Function code
    .shamt_out(shamt_out_RREX),             // Shift amount
    .regWrite_out(regWrite_out_RREX), 
    .memRead_out(memRead_out_RREX), 
    .memWrite_out(memWrite_out_RREX), 
    .aluSrc_out(aluSrc_out_RREX), // Control signals
    .aluOp_out(aluOp_out_RREX),
    .mem_to_reg_out(mem_to_reg_out_RREX)              // ALU Operation control
);

wire mem_to_reg_out_RREX;
wire [31:0] mux_result;
wire [31:0] alu_result;
wire zero;

forwarding_unit forwarding_unit_uut(
    .rs1(rs_out_RREX), 
    .rs2(rt_out_RREX),                 // source registers of instruction in EX
    .ex_mem_rd(rd_out_EXMEM), 
    .mem_wb_rd(rd_out_MEMWB),     // destination registers in EX/MEM and MEM/WB
    .ex_mem_reg_write(regWrite_out_EXMEM), 
    .mem_wb_reg_write(regWrite_out_MEMWB),
    .forward_a(forward_a), 
    .forward_b(forward_b)
);



    wire [1:0] forward_a, forward_b;
    
    
   
    
    //ALU ALU_UUT(
    //.a(regData1_out_RREX),
    //.b(mux_result),
    //.ctr_line(aluOp_out_RREX),
    
    //.alu_result(alu_result),
    //.zero(zero)
//);
wire [31:0] src_a;
wire [31:0] src_b;

ALU_FORWARDING_MUX_A ALU_FORWARDING_MUX_A_UUT(
    .from_rr(regData1_out_RREX),       // data from RR stage (reg file)
    .from_ex_mem(aluResult_out_EXMEM),   // data forwarded from EX/MEM
    .from_mem_wb(write_data_input_rr_stage),   // data forwarded from MEM/WB
    .sel(forward_a),            // select signal from forwarding unit
    .out(src_a)       // final operand for ALU
    );
    
ALU_FORWARDING_MUX_B ALU_FORWARDING_MUX_B_UUT(
    .from_rr(regData2_out_RREX),       // data from RR stage (reg file)
    .from_ex_mem(aluResult_out_EXMEM),   // data forwarded from EX/MEM
    .from_mem_wb(write_data_input_rr_stage),   // data forwarded from MEM/WB
    .sel(forward_b),            // select signal from forwarding unit
    .out(src_b)       // final operand for ALU
    );

    ALU ALU_UUT(
    .a(src_a),
    .b(mux_result),
    .ctr_line(aluOp_out_RREX),
    
    .alu_result(alu_result),
    .zero(zero)
);



//not needed
    EX_ADD_SIGNEXT EX_ADD_SIGNEXT_UUT( 
    .pc_in(pc_out_RREX),
    .signext(signExtImm_out_RREX),
    .pc_EXMEM(pc_EXMEM_in)
    );
//----delete later and fix     

    
    wire [31:0] pc_EXMEM_in;

ALU_Sourcce_Control_MUX ALUSRC_UUT(
    .ALUSRC(aluSrc_out_RREX),
    .register_data(src_b),
    .immediate_data(signExtImm_out_RREX),
    .mux_result(mux_result)
    );
    
    wire [31:0] aluResult_out_EXMEM;      // ALU result for MEM stage
    wire [31:0] regData2_out_EXMEM;       // Data for memory write
    wire [4:0] rt_out_EXMEM, rd_out_EXMEM;      // Register addresses
    wire regWrite_out_EXMEM, memRead_out_EXMEM, memWrite_out_EXMEM; // Control signals
    wire memToReg_out_EXMEM;
    
    wire [31:0] pc_option_2;
    
  EX_MEM EX_MEM_UUT(
    .clk(clk), 
    .reset(reset),                     // Clock & Reset signals
    .aluResult_in(alu_result),            // ALU computation result
    .regData2_in(regData2_out_RREX),             // Value to be written to memory (for store instructions)
    .rt_in(rt_out_RREX), 
    .rd_in(rd_out_RREX),             // Register addresses
    .regWrite_in(regWrite_out_RREX), 
    .memRead_in(memRead_out_RREX), 
    .memWrite_in(memWrite_out_RREX),
    .mem_to_reg_in(mem_to_reg_out_RREX),
    .pc_in(pc_EXMEM_in),
    .pc_out_EXMEM(pc_option_2), // Control signals
    .aluResult_out(aluResult_out_EXMEM),      // ALU result for MEM stage
    .regData2_out(regData2_out_EXMEM),       // Data for memory write
    .rt_out(rt_out_EXMEM), 
    .rd_out(rd_out_EXMEM),      // Register addresses
    .regWrite_out(regWrite_out_EXMEM),
    .memRead_out(memRead_out_EXMEM), 
    .memWrite_out(memWrite_out_EXMEM),
    .mem_to_reg_out(mem_to_reg_out_EXMEM)
     // Control signals
);
    wire mem_to_reg_out_EXMEM;
    wire [31:0] readData_out;

    memory memory_uut(
    .clk(clk),                // Clock signal for synchronous write
    .reset(reset),              // Reset signal to initialize memory
    .memWrite(memWrite_out_EXMEM),           // Control signal for writing data
    .memRead(memRead_out_EXMEM),            // Control signal for reading data
    .address(aluResult_out_EXMEM),     // Memory address
    .writeData(regData2_out_EXMEM),   // Data to be written
    .readData(readData_out) // Data read from memory
    );
    
    wire [31:0] memReadData_out_MEMWB;    // Data read from memory for WB stage
    wire [31:0] aluResult_out_MEMWB;      // ALU result for WB stage
    wire [4:0] rd_out_MEMWB;              // Destination register address
    wire regWrite_out_MEMWB, memToReg_out_MEMWB; 
    
    MEM_WB MEM_WB_UUT(
    .clk(clk), 
    .reset(reset),                     // Clock & Reset signals
    .memReadData_in(readData_out),          // Data read from memory (for lw)
    .aluResult_in(aluResult_out_EXMEM),            // ALU result (for R-type and addi)
    .rd_in(rd_out_EXMEM),                    // Destination register address
    .regWrite_in(regWrite_out_EXMEM), 
    .memToReg_in(mem_to_reg_out_EXMEM),       // Control signals
    .memReadData_out(memReadData_out_MEMWB),    // Data read from memory for WB stage
    .aluResult_out(aluResult_out_MEMWB),      // ALU result for WB stage
    .rd_out(rd_out_MEMWB),              // Destination register address
    .regWrite_out(regWrite_out_MEMWB), 
    .memToReg_out(memToReg_out_MEMWB) // Control signals
   );
   
   
   
   
   WB_MUX WB_MUX_UUT(
    .data_read(memReadData_out_MEMWB),
    .address_to_store(aluResult_out_MEMWB),
    .WBSRC(memToReg_out_MEMWB),
    .data_out(write_data_input_rr_stage)
    );
    

    
endmodule
