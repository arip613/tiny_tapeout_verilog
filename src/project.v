/*
 * Copyright (c) 2026 Ari Polonsky
 * SPDX-License-Identifier: Apache-2.0
 *
 * Simple CPU for Tiny Tapeout - WORK IN PROGRESS.
 * Right now this top module only wires up the first finished block: the 4-bit
 * loadable counter (counter.v) that will become the CPU's program counter.
 * The ALU, accumulator and instruction decoder are planned (see ../planned/).
 */

`default_nettype none

module tt_um_arip613_cpu (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // ui_in[3:0] = value to load, ui_in[4] = load, ui_in[5] = count enable
  wire [3:0] pc;

  counter program_counter (
      .load     (ui_in[4]),
      .loadValue(ui_in[3:0]),
      .clk      (clk),
      .rstN     (rst_n),
      .enable   (ui_in[5]),
      .count    (pc)
  );

  // uo_out[3:0] = program counter value; the rest is unused for now
  assign uo_out  = {4'b0000, pc};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, ui_in[7:6], uio_in, 1'b0};

endmodule
