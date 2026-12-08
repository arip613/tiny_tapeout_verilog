// PLACEHOLDER - NOT IMPLEMENTED YET. Part of the planned CPU (see README.md).
// Not listed in info.yaml, so it is not part of the chip build.
// Planned: 4-bit accumulator register that holds the ALU result.

`default_nettype none

module accumulator (
    input  wire       clk,
    input  wire       rstN,    // active-low reset, same style as counter.v
    input  wire       write,   // store d on the next clock edge
    input  wire [3:0] d,
    output wire [3:0] q
);

  // TODO: implement
  assign q = 4'b0000;

  wire _unused = &{clk, rstN, write, d, 1'b0};

endmodule
