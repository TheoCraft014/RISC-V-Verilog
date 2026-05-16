`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.11.2025 15:01:29
// Design Name: 
// Module Name: imm_gen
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


module imm_gen(
    input [31:0] in,
    output reg [31:0] out);
    
    
    always @(*) begin
        case(in[6:0]) //opcode
            7'b0000011: // lw I-imm
                        begin
                         out[31:11] = {21{in[31]}};
                         out[10:5] = in[30:25];
                         out[4:1] = in[24:21];
                         out[0] = in[20];
                        end
            7'b0100011: // sw S-imm
                        begin
                         out[31:11] = {21{in[31]}};
                         out[10:5] = in[30:25];
                         out[4:1] = in[11:8];
                         out[0] = in[7];
                        end
            7'b0010011: // I-imm
                        begin
                         out[31:11] = {21{in[31]}};
                         out[10:5] = in[30:25];
                         out[4:1] = in[24:21];
                         out[0] = in[20];
                        end
            7'b1100011: // B-imm
                        begin
                         out[31:12] = {20{in[31]}};
                         out[11] = in[7];
                         out[10:5] = in[30:25];
                         out[4:1] = in[11:8];
                         out[0] = 1'b0;
                        end
            default:
                        out = 32'b0;
        endcase
    end
    
endmodule
