// PLACEHOLDER - NOT IMPLEMENTED YET. Part of the planned CPU (see README.md).
// Not listed in info.yaml, so it is not part of the chip build.
// Planned: 4-bit ALU (operations still to be decided).

`default_nettype none

module alu (
    input  wire [3:0] a,       // accumulator
    input  wire [3:0] b,       // operand from the instruction
    input  wire [1:0] op,      // operation select
    output wire [3:0] result,
    output wire       zero     // result == 0, for conditional jumps
);

  // TODO: implement
  assign result = 4'b0000;
  assign zero   = 1'b0;

  wire _unused = &{a, b, op, 1'b0};

endmodule
