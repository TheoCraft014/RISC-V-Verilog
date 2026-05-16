`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2025 22:13:29
// Design Name: 
// Module Name: MEM_WB_pipe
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


module MEM_WB_pipe(
    input clk,
    input reset,
    input[31:0] data_in, // data_memory_mem
    input[31:0] alu_in,
    input[4:0] rd_in,
    input RegWrite_in, MemtoReg_in,
    input write,
    
    output reg[31:0] data_out, // data_memory_mem
    output reg[31:0] alu_out,
    output reg[4:0] rd_out,
    output reg RegWrite_out, MemtoReg_out
    );
    
      always @(posedge clk or posedge reset) begin
        if (reset) begin
            data_out <= 32'b0;
            alu_out <= 32'b0;
            rd_out <= 5'b0;
            RegWrite_out <= 1'b0;
            MemtoReg_out <= 1'b0;
        end
        else if (write) begin
            data_out <= data_in;
            alu_out <= alu_in;
            rd_out <= rd_in;
            RegWrite_out <= RegWrite_in;
            MemtoReg_out <= MemtoReg_in;
        end
    end

endmodule
