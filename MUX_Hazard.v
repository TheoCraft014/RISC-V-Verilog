`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.12.2025 22:15:47
// Design Name: 
// Module Name: MUX_FORWARD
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


module MUX_FORWARD(
    input[31:0] ina, inb, inc, ind,
    input[1:0] sel,
    output[31:0] out
    );
    
    assign out = (sel == 2'b00) ? ina :
                 (sel == 2'b01) ? inb :
                 (sel == 2'b10) ? inc : 
                 ind;

endmodule
