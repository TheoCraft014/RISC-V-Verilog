`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 15:01:26
// Design Name: 
// Module Name: PC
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


module PC(input clk, res, write,
            input[31:0] in,
            output reg [31:0] out    
    );
    
    always @(posedge clk or posedge res) begin
        if (res) // la reset e 0x0
            out <= 32'h0;
         else if (write)// write e activ
            out <= in; // preia valoarea de input
    end
endmodule
