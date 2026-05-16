# RISC-V-Verilog

  This project implement s32-bit pipelined RISC-V processor with hazards detection in Verilog using the 5 stages: Fetch(IF), Decode(ID), Execute(EX), Memory(MB) and Writeback(WB).

The design includes:

Pipeline registers between stages
Hazard detection unit
Forwarding unit
Branch handling
Data memory interface
Register write-back logic

  A complete simulation testbench test_riscv_stud.v is avalaible.
  The full RISC-V pipeline is implemented in top.v, which controls the whole logic. It is divided into submodules for each stage (IF,ID,EX,MEM,WB) separated by pipeline stages.
  Each instruction is in the form of a binary code, read in the fetch instruction from code_stud.mem in the instruction_memory.v file.

The RISC-V pipe has the input variables: 
-clk:	Processor clock signal
-reset:	Resets the processor state

and the output variables:
-PC_EX:	Program counter in EX stage
-ALU_OUT_EX:	ALU result from EX stage
-PC_MEM:	Branch target address in MEM stage
-PCSrc:	Branch decision signal
-DATA_MEMORY_MEM:	Data read from memory
-ALU_DATA_WB:	Data written back to registers
-forwardA:	Forwarding control for ALU input A
-forwardB:	Forwarding control for ALU input B
-pipeline_stall:	Indicates pipeline stall condition
