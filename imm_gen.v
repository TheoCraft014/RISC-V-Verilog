`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 16:29:58
// Design Name: 
// Module Name: IF_ID_pipe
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


module IF_ID_pipe(
    input clk,
    input reset,
    input[31:0] pc_in,
    input[31:0] instruction_IF,
    input write,
    
    output reg[31:0] PC_out,
    output reg[31:0] Instruction_out
    );
    
    always @(posedge clk or posedge reset)
    begin
        if(reset)
            begin
                PC_out <= 32'b0;
                Instruction_out <= 32'b0;
            end 
        else if (write)
            begin
                PC_out <= pc_in;
                Instruction_out <= instruction_IF;
            end
    end
    
endmodule
