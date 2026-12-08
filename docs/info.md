<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This is the first block of a simple 4-bit CPU that is still being designed: the **program counter**.

It is a 4-bit synchronous counter with an active-low synchronous reset, a parallel load and a count enable. On each rising clock edge:

1. If `rst_n` is low, the count resets to 0.
2. Otherwise, if `load` is high, the count is set to the 4-bit load value.
3. Otherwise, if `count enable` is high, the count goes up by 1, wrapping from 15 to 0.

The count is shown on `uo[3:0]`. In the finished CPU, `load` is how a jump instruction will set the next address. The ALU, accumulator and instruction decoder aren't implemented yet.

## How to test

1. Hold `rst_n` low for at least one clock edge: `uo[3:0]` reads 0.
2. Release reset and set `ui[5]` (count enable) high. The count on `uo[3:0]` goes up by 1 every clock edge. Run the clock slowly (about 10 Hz) or single-step it to watch it.
3. Set `ui[5]` low and the count holds.
4. Put a value on `ui[3:0]` and set `ui[4]` (load) high for one clock edge. The count jumps to that value. Load takes priority over count enable.

## External hardware

None. The demo board's input switches and output LEDs are enough.
