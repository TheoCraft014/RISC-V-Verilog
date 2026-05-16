`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.10.2025 15:12:45
// Design Name: 
// Module Name: instruction_memory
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


module instruction_memory(
    input[9:0] address,
    output reg [31:0] instruction
    );
    
    //memoria noastra cu dimensiunea cuvantului de 4 byte
    //si capacitatea totala de 1024 de cuvinte
    reg [31:0] codeMemory [0:1023];

    integer i;
    initial begin
        for (i=0; i< 1024; i=i+1)
            codeMemory[i] = 32'h0; //initializam toata memoria cu 0x0
        //dupa care citim fisierul si inseram programul nostru la inceputul memoriei (adresa 0x0)
        $readmemb("code_stud.mem", codeMemory); //code.mem este fisierul ce contine programul nostru in limbaj masina (binar)
    end

    always@(*) begin
        //citim instructiunea de la adresa oferita ca input
        instruction = codeMemory[address];
    end
endmodule
