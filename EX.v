`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.12.2025 15:04:08
// Design Name: 
// Module Name: data_memory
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


module data_memory(
    input clk,
    input mem_read, //activare citire in memorie
    input mem_write, //activare scriere in memorie
    input[31:0] address, //adresa scriere/citire
    input[31:0] write_data, //val scrisa in memorie 
    output reg[31:0] read_data //val citita din memorie
    );
    
    reg[31:0] mem_array[0:1023];
    
    integer i;
    // initializare registru cu 0
    initial begin
        for (i = 0; i< 1024; i = i + 1) begin 
            mem_array[i] = 32'b0; 
        end
    end 
    
    // scriere - secvential
    // store
    always @(posedge clk) begin
        if (mem_write)
            mem_array[address[11:2]] <= write_data;
    end
    
    // citire - combinational
    // load
    always @(*) 
    begin
        if (mem_read)
            read_data <= mem_array[address[11:2]];
    end

endmodule