module ALUcontrol(input [1:0] ALUop,
                  input [6:0] funct7,
                  input [2:0] funct3,
                  output reg[3:0] ALUinput);

always @(*) begin
    ALUinput = 4'b0000;
     case(ALUop)
        // ld, sd
        2'b00: ALUinput = 4'b0010;
        2'b01: begin
            case(funct3)
                3'b000, 3'b001: ALUinput = 4'b0110; // beq, bne
                3'b100, 3'b101: ALUinput = 4'b1000; // blt, bge
                3'b110, 3'b111: ALUinput = 4'b0111; // bltu, bgeu
                default: ALUinput = 4'b0000;
            endcase
        end
        
        2'b10: begin // R - type
            case({funct7, funct3})
            10'b0000000000: ALUinput = 4'b0010; //add
            10'b0100000000: ALUinput = 4'b0110; // sub
            10'b0000000111: ALUinput = 4'b0000; //and
            10'b0000000110: ALUinput = 4'b0001; // or
            10'b0000000100: ALUinput = 4'b0011; // xor
            10'b0000000101: ALUinput = 4'b0101; // srl
            10'b0000000001: ALUinput = 4'b0100; //sll
            10'b0100000101: ALUinput = 4'b1001; //sra
            10'b0000000011: ALUinput = 4'b0111; //sltu
            10'b0000000010: ALUinput = 4'b1000; //slt
           
            default: ALUinput = 4'b0000;
            endcase
        end
        
        2'b11: begin // I-type
            case(funct3)
            3'b000: ALUinput = 4'b0010; //addi
            3'b111: ALUinput = 4'b0000; //andi
            3'b110: ALUinput = 4'b0001; // ori
            3'b100: ALUinput = 4'b0011; // xori
            3'b101: 
            begin
                if (funct7[5])
                    ALUinput = 4'b1001; //srai
                else
                    ALUinput = 4'b0101; //srli
            end
            3'b001: ALUinput = 4'b0100; //slli
            3'b010: ALUinput = 4'b1001; //slti
            3'b011: ALUinput = 4'b1001; //sltiu
            
            default: ALUinput = 4'b0000;
            endcase
            end
            
        default: ALUinput = 4'b0000;
     endcase
 end
endmodule
