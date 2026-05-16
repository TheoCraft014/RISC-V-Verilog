`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2025 16:37:00
// Design Name: 
// Module Name: MUX_Hazard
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


module MUX_Hazard(
    input MemRead,MemtoReg,MemWrite,RegWrite,Branch,ALUSrc,
    input [1:0] ALUop,
    input control_sel, zero, // zero = 0
    
    output O_MemRead,O_MemtoReg, O_MemWrite,O_RegWrite,O_Branch, O_ALUSrc,
    output [1:0] O_ALUop);
    
    assign O_MemRead   = control_sel ? zero : MemRead;
    assign O_MemtoReg  = control_sel ? zero : MemtoReg;
    assign O_MemWrite  = control_sel ? zero : MemWrite;
    assign O_RegWrite  = control_sel ? zero : RegWrite;
    assign O_Branch    = control_sel ? zero : Branch;
    assign O_ALUSrc    = control_sel ? zero : ALUSrc;
    assign O_ALUop     = control_sel ? {zero, zero} : ALUop;

endmodule
