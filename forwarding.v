`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2025 17:04:31
// Design Name: 
// Module Name: EX_MEM_pipe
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


module EX_MEM_pipe(
    input clk,
    input reset,
    input[31:0] PC_in,
    input[31:0] ALU_in,
    input zero_in,
    
    input RegWrite_in, MemtoReg_in,
    input MemRead_in, MemWrite_in, Branch_in,
    
    input[2:0] FUNCT3_in,
    input[4:0] RD_in,
    input[31:0] REG2_DATA_in,
    input write,
    
    output reg[31:0] PC_out,
    output reg[31:0] ALU_out,
    output reg zero_out,
    
    output reg RegWrite_out,MemtoReg_out,MemRead_out,MemWrite_out,
    output reg Branch_out,
    
    output reg[2:0] FUNCT3_out,
    output reg[4:0] RD_out,
    output reg[31:0] REG2_DATA_out
    );
    
    always @(posedge clk or posedge reset)
    begin
        if(reset)
            begin
                PC_out <= 32'b0;
                ALU_out <= 32'b0;
                zero_out <= 1'b0;
                RegWrite_out <= 1'b0;
                MemtoReg_out <= 1'b0;
                MemRead_out <= 1'b0;
                MemWrite_out <= 1'b0;
                Branch_out <= 1'b0;
                FUNCT3_out <= 3'b0;
                RD_out <= 5'b0;
                REG2_DATA_out <= 32'b0;
                
            end 
        else if (write)
            begin
                PC_out <= PC_in;
                ALU_out <= ALU_in;
                zero_out <= zero_in;
                RegWrite_out <= RegWrite_in;
                MemtoReg_out <= MemtoReg_in;
                MemRead_out <= MemRead_in;
                MemWrite_out <= MemWrite_in;
                Branch_out <= Branch_in;
                FUNCT3_out <= FUNCT3_in;
                RD_out <= RD_in;
                REG2_DATA_out <= REG2_DATA_in;
            end
    end
endmodule
