`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2025 15:00:25
// Design Name: 
// Module Name: hazard_detection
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


module hazard_detection(
input [4:0] rd, rs1, rs2,
input MemRead,
output reg PCwrite, IF_IDwrite, control_sel
);

    always@(*) begin 
        if (MemRead && ((rd == rs1)||(rd == rs2))) begin
              // daca avem hazard, stall the pipeline
              PCwrite = 1'b0;
              IF_IDwrite = 1'b0;
              control_sel = 1'b1;
        end
        else begin 
              // daca nu mergem mai departe
              PCwrite = 1'b1;
              IF_IDwrite = 1'b1;
              control_sel = 1'b0;
        end  
    end                         
    
endmodule
