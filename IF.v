`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2025 17:04:04
// Design Name: 
// Module Name: ID_EX_pipe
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


module ID_EX_pipe(
    input clk,
    input reset,
    input[31:0] PC_in,
    input[31:0] IMM_in,
    input[31:0] ALU_A_in, ALU_B_in,
    
    input RegWrite_in, MemtoReg_in,
    input MemRead_in, MemWrite_in,
    input [1:0] ALUop_in,
    input ALUSrc_in,
    input Branch_in,
    
    input[2:0] FUNCT3_in,
    input[6:0] FUNCT7_in,
    input[4:0] RD_in, RS1_in, RS2_in,
    input write,
    
    output reg[31:0] PC_out,
    output reg[31:0] IMM_out,
    output reg[31:0] ALU_A_out, ALU_B_out,
    
    output reg RegWrite_out,MemtoReg_out,MemRead_out,MemWrite_out,
    output reg [1:0] ALUop_out,
    output reg ALUSrc_out,
    output reg Branch_out,
    
    output reg[2:0] FUNCT3_out,
    output reg[6:0] FUNCT7_out,
    output reg[4:0] RD_out, RS1_out, RS2_out
    );
    
    always @(posedge clk or posedge reset)
    begin
        if(reset)
            begin
               PC_out <= 32'b0;
               IMM_out <= 32'b0;
               ALU_A_out <= 32'b0;
               ALU_B_out <= 32'b0;
               RegWrite_out <= 1'b0;
               MemtoReg_out <= 1'b0;
               MemRead_out <= 1'b0;
               MemWrite_out <= 1'b0;
               ALUop_out <= 2'b0;
               ALUSrc_out <= 1'b0;
               Branch_out <= 1'b0;
               FUNCT3_out <= 3'b0;
               FUNCT7_out <= 7'b0;
               RD_out <= 5'b0;
               RS1_out <= 5'b0;
               RS2_out <= 5'b0;
                
            end 
        else if (write)
            begin
                PC_out <= PC_in;
                IMM_out <= IMM_in;
                ALU_A_out <= ALU_A_in;
                ALU_B_out <= ALU_B_in;
                RegWrite_out <= RegWrite_in;
                MemtoReg_out <= MemtoReg_in;
                MemRead_out <= MemRead_in;
                MemWrite_out <= MemWrite_in;
                ALUop_out <= ALUop_in;
                ALUSrc_out <= ALUSrc_in;
                Branch_out <= Branch_in;
                FUNCT3_out <= FUNCT3_in;
                FUNCT7_out <= FUNCT7_in;
                RD_out <= RD_in;
                RS1_out <= RS1_in;
                RS2_out <= RS2_in;
            end
    end
    
endmodule
