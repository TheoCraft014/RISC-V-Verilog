`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2025 23:14:53
// Design Name: 
// Module Name: forwarding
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


module forwarding(
    input [4:0] rs1, rs2, ex_mem_rd, mem_wb_rd,
    input ex_mem_regwrite, mem_wb_regwrite,
    output reg[1:0] forwardA, forwardB
    );
    
    always @(*) begin
        // register file fara hazard
        forwardA = 2'b00;
        forwardB = 2'b00;
        
        // 1. Pentru hazard in etapa EX:
        // rezultat ALU din ciclul anterior
        if (ex_mem_regwrite &&
            (ex_mem_rd != 5'b0) &&
            (ex_mem_rd == rs1))
                forwardA = 2'b10;
                
        if (ex_mem_regwrite &&
            (ex_mem_rd != 5'b0) &&
            (ex_mem_rd == rs2))
                forwardB = 2'b10;
                
        // 2. Pentru hazard in etapa MEM:
        // rezultat WB
        if (mem_wb_regwrite &&
            (mem_wb_rd != 5'b0) &&
            // conditie negativa etapa 1
            !(ex_mem_regwrite &&
                (ex_mem_rd != 5'b0) &&
                (ex_mem_rd == rs1)) &&
             (mem_wb_rd == rs1))
                forwardA = 2'b01;
                
        if (mem_wb_regwrite &&
            (mem_wb_rd != 5'b0) &&
            // conditie negativa etapa 1
            !(ex_mem_regwrite &&
                (ex_mem_rd != 5'b0) &&
                (ex_mem_rd == rs2)) &&
             (mem_wb_rd == rs2))
                forwardB = 2'b01;
    end
    
endmodule
