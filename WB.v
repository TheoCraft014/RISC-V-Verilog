`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 14:42:46
// Design Name: 
// Module Name: RISC_V_IF_ID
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

module RISC_V(
  input clk,reset,
  
  output[31:0] PC_EX,
  output[31:0] ALU_OUT_EX,
  output[31:0] PC_MEM,
  output PCSrc,
  output[31:0] DATA_MEMORY_MEM,
  output[31:0] ALU_DATA_WB,
  output[1:0] forwardA, forwardB,
  output pipeline_stall
    );
  
  wire write = 1'b1;
  wire IF_ID_write;
  wire PC_write;
  wire [31:0] PC_Branch;
  
  wire [31:0] PC_ID;
  wire [31:0] INSTRUCTION_ID;
  wire [31:0] IMM_ID;
  wire [31:0] REG_DATA1_ID, REG_DATA2_ID;
  
  wire [2:0] FUNCT3_ID;
  wire [6:0] FUNCT7_ID;
  wire [6:0] OPCODE_ID;
  wire [4:0] RD_ID;
  wire [4:0] RS1_ID;
  wire [4:0] RS2_ID;
  wire RegWrite_ID,MemtoReg_ID,MemRead_ID,MemWrite_ID;
  wire [1:0] ALUop_ID;
  wire ALUSrc_ID;
  wire Branch_ID; 
   
  wire[31:0] PC_IF, Instruction_IF;
  IF fetch(clk, reset, PCSrc, PC_write, PC_Branch, PC_IF, Instruction_IF);
   
  IF_ID_pipe pipe1(clk, reset, PC_IF, Instruction_IF, IF_ID_write, PC_ID, INSTRUCTION_ID);
  
  wire[4:0] RD_WB;
  wire RegWrite_WB, MemtoReg_WB;                 
  ID decode(clk, PC_ID, INSTRUCTION_ID, RegWrite_WB, ALU_DATA_WB, RD_WB, IMM_ID,
             REG_DATA1_ID, REG_DATA2_ID,
             RegWrite_ID,MemtoReg_ID,MemRead_ID,MemWrite_ID,
             ALUop_ID, ALUSrc_ID, Branch_ID, 
             FUNCT3_ID, FUNCT7_ID, OPCODE_ID,
             RD_ID, RS1_ID, RS2_ID);
   
  wire[31:0] IMM_EX;
  wire RegWrite_EX,MemtoReg_EX,MemRead_EX,MemWrite_EX;
  wire [1:0] ALUop_EX;
  wire ALUSrc_EX;
  wire Branch_EX;
    
  wire[2:0] FUNCT3_EX;
  wire[6:0] FUNCT7_EX;
  wire[4:0] RD_EX, RS1_EX, RS2_EX;
  wire ZERO_EX;
  wire [31:0] PC_Branch_EX, REG_DATA2_EX_FINAL;
   
  hazard_detection hazard_detection_unit(RD_EX, RS1_ID, RS2_ID, MemRead_EX,
                                            PC_write, IF_ID_write, pipeline_stall);

  wire O_MemRead,O_MemtoReg, O_MemWrite,O_RegWrite,O_Branch, O_ALUSrc;
  wire [1:0] O_ALUop;    
    
  MUX_Hazard mux_hazard(MemRead_ID,MemtoReg_ID,MemWrite_ID, RegWrite_ID,Branch_ID,ALUSrc_ID,
                            ALUop_ID, pipeline_stall, 1'b0,
                            O_MemRead,O_MemtoReg, O_MemWrite,O_RegWrite,O_Branch, O_ALUSrc,
                            O_ALUop);
   
  wire[31:0] REG_DATA1_EX, REG_DATA2_EX;
  ID_EX_pipe pipe2(clk, reset, PC_ID, IMM_ID, REG_DATA1_ID, REG_DATA2_ID,
                    O_RegWrite, O_MemtoReg, O_MemRead, O_MemWrite,
                    O_ALUop, O_ALUSrc, O_Branch, FUNCT3_ID, FUNCT7_ID, RD_ID, RS1_ID, RS2_ID,
                    write,
                    PC_EX, IMM_EX, REG_DATA1_EX, REG_DATA2_EX,
                    RegWrite_EX, MemtoReg_EX, MemRead_EX, MemWrite_EX,
                    ALUop_EX, ALUSrc_EX, Branch_EX, FUNCT3_EX, FUNCT7_EX, RD_EX, RS1_EX, RS2_EX);
   
  wire[31:0] ALU_OUT_MEM;
  EX execute(IMM_EX,
     REG_DATA1_EX,
     REG_DATA2_EX,
     PC_EX,
     FUNCT3_EX,
     FUNCT7_EX,
     RD_EX,
     RS1_EX,
     RS2_EX,
     RegWrite_EX, MemtoReg_EX, MemRead_EX, MemWrite_EX,
     ALUop_EX,
    ALUSrc_EX, Branch_EX,
    forwardA, forwardB,
    ALU_DATA_WB, ALU_OUT_MEM,
    ZERO_EX,
    ALU_OUT_EX, PC_Branch_EX,
    REG_DATA2_EX_FINAL
    );
   
  
  wire[31:0] REG_DATA2_MEM_FINAL;
  wire ZERO_MEM, RegWrite_MEM, MemtoReg_MEM, MemRead_MEM, MemWrite_MEM, Branch_MEM;
  wire[2:0] FUNCT3_MEM;
  wire[4:0] RD_MEM;
 
    forwarding forwarding_unit(RS1_EX, RS2_EX, 
                                RD_MEM, RD_WB,
                                 RegWrite_MEM, RegWrite_WB,
                                 forwardA, forwardB);  
    
    
  EX_MEM_pipe pipe3(clk, reset, PC_Branch_EX, ALU_OUT_EX,
                    ZERO_EX, RegWrite_EX, MemtoReg_EX, MemRead_EX, MemWrite_EX, Branch_EX,
                    FUNCT3_EX, RD_EX, REG_DATA2_EX_FINAL,
                    write,
                    PC_MEM, ALU_OUT_MEM,
                    ZERO_MEM, RegWrite_MEM, MemtoReg_MEM, MemRead_MEM, MemWrite_MEM, Branch_MEM,
                    FUNCT3_MEM, RD_MEM, REG_DATA2_MEM_FINAL);
   
  MEM memory(clk, MemRead_MEM, MemWrite_MEM, ALU_OUT_MEM,
             REG_DATA2_MEM_FINAL, ZERO_MEM, Branch_MEM, FUNCT3_MEM,
               DATA_MEMORY_MEM, PCSrc);
   
  wire[31:0] DATA_Memory_WB;
  wire[31:0] ALU_OUT_WB;
   
  MEM_WB_pipe pipe4(clk, reset, DATA_MEMORY_MEM,
                    ALU_OUT_MEM, RD_MEM, RegWrite_MEM,
                    MemtoReg_MEM, 
                    write,
                    DATA_Memory_WB, ALU_OUT_WB, RD_WB,
                    RegWrite_WB, MemtoReg_WB);
   
  WB write_back(ALU_OUT_WB, DATA_Memory_WB,
                 MemtoReg_WB, ALU_DATA_WB);

endmodule
