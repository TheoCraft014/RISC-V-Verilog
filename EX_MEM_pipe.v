`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2025 17:03:29
// Design Name: 
// Module Name: EX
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


module EX(
    input [31:0] IMM_EX,
    input [31:0] REG_DATA1_EX,
    input [31:0] REG_DATA2_EX,
    input [31:0] PC_EX,
    input [2:0] FUNCT3_EX,
    input [6:0] FUNCT7_EX,
    input[4:0] RD_EX,
    input[4:0] RS1_EX,
    input[4:0] RS2_EX,
    
    input RegWrite_EX, MemtoReg_EX, MemRead_EX, MemWrite_EX,
    input[1:0] ALUop_EX,
    input ALUSrc_EX, Branch_EX,
    
    input[1:0] forwardA, forwardB,
    
    input[31:0] ALU_DATA_WB, ALU_OUT_MEM,
    
    output ZERO_EX,
    output[31:0] ALU_OUT_EX, PC_Branch_EX,
    output[31:0] REG_DATA2_EX_FINAL
    );
    
    sum imm_sum(PC_EX, IMM_EX, PC_Branch_EX);
    
    wire[31:0] ALU_Source1, MUX_B_temp, ALU_Source2;
    MUX_FORWARD mux_A(REG_DATA1_EX, ALU_DATA_WB, ALU_OUT_MEM, 
                           0, forwardA, ALU_Source1);
                
    MUX_FORWARD mux_B(REG_DATA2_EX, ALU_DATA_WB, ALU_OUT_MEM,
                           0, forwardB, MUX_B_temp);
    
    mux2_1 MUX(MUX_B_temp, IMM_EX, ALUSrc_EX, ALU_Source2);
    
    wire[3:0]ALUCode;
    ALUcontrol alu_control(ALUop_EX, FUNCT7_EX,
                           FUNCT3_EX, ALUCode);
                           
    ALU arith_logic_unit(ALUCode, ALU_Source1, ALU_Source2,
                         ZERO_EX, ALU_OUT_EX);
                         
    assign REG_DATA2_EX_FINAL = MUX_B_temp;
endmodule
