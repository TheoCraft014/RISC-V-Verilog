`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 16:55:36
// Design Name: 
// Module Name: registers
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


module registers(
    input clk, reg_write,
    input[4:0] read_reg1, read_reg2, write_reg,
    input [31:0] write_data,
    output[31:0] read_data1, read_data2
    );
    
     // Sumator in IF - instantiere
    reg [31:0] reg_array [31:0];
    
    integer i;
    initial begin
    for(i=0; i<32; i=i+1) 
        reg_array[i] = i;
    end
    
    always @(posedge clk) begin
        if (reg_write && write_reg != 0)
            reg_array[write_reg] <= write_data;
    end
    
    assign read_data1 = reg_array[read_reg1];
    
    assign read_data2 = reg_array[read_reg2];
    
endmodule
