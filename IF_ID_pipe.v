`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 14:50:31
// Design Name: 
// Module Name: IF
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


module IF(
    input clk, reset,
    input PCSrc, PC_write,
    input[31:0] PC_Branch,
    
    output[31:0] PC_IF,
    output[31:0] Instruction_IF
    );
    
    wire[31:0] PC_IF_4, PC_mux;
    mux2_1 mux(PC_IF_4, PC_Branch, PCSrc, PC_mux); 
    
    PC counter(clk, reset, PC_write, PC_mux, PC_IF);
    adder sumator(PC_IF, 32'd4, PC_IF_4);
    
    instruction_memory memory(PC_IF[11:2], Instruction_IF);
    
endmodule
