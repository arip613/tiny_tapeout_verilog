// PLACEHOLDER - NOT IMPLEMENTED YET. Part of the planned CPU (see README.md).
// Not listed in info.yaml, so it is not part of the chip build.
// Planned: turns an 8-bit instruction from ui_in into control signals.
// The instruction format is still to be decided.

`default_nettype none

module decoder (
    input  wire [7:0] instr,
    input  wire       zero,      // from the ALU
    output wire [1:0] aluOp,
    output wire [3:0] operand,
    output wire       accWrite,  // store the ALU result in the accumulator
    output wire       pcLoad     // jump: load operand into the program counter
);

  // TODO: implement
  assign aluOp    = 2'b00;
  assign operand  = 4'b0000;
  assign accWrite = 1'b0;
  assign pcLoad   = 1'b0;

  wire _unused = &{instr, zero, 1'b0};

endmodule
