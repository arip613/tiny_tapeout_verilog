![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# Simple CPU for Tiny Tapeout (in progress)

I'm designing a simple CPU in Verilog to fabricate on a shared silicon chip through [Tiny Tapeout](https://tinytapeout.com).

**Status: in progress.** The first block, a 4-bit loadable **program counter**, is written, tested and wired to the chip pins. The rest of the CPU (ALU, accumulator, instruction decoder) is still placeholders in [`planned/`](planned/).

## What's here now

| File | What it is |
|---|---|
| [`src/counter.v`](src/counter.v) | 4-bit counter with synchronous active-low reset, parallel load and count enable. This will be the CPU's program counter. |
| [`src/project.v`](src/project.v) | Tiny Tapeout top module (`tt_um_arip613_cpu`): connects the counter to the chip pins |
| [`test/counter_tb.v`](test/counter_tb.v) | My Verilog testbench for the counter: reset, count, pause, wraparound, load |
| [`test/test.py`](test/test.py) | The same checks as a cocotb test through the Tiny Tapeout pins (runs in GitHub Actions) |
| [`planned/`](planned/) | Draft plan and placeholder modules for the rest of the CPU |

## Pinout

| Pin | Use |
|---|---|
| `ui[3:0]` | Value to load |
| `ui[4]` | Load (takes priority over count enable) |
| `ui[5]` | Count enable |
| `uo[3:0]` | Program counter value |
| `rst_n` | Reset to 0 (active low, synchronous) |

All other pins are unused for now.

## Simulate it

With [Icarus Verilog](https://github.com/steveicarus/iverilog):

```bash
iverilog -o sim src/counter.v test/counter_tb.v && vvp sim
```

With cocotb, the same way the GitHub Actions test runs:

```bash
pip install -r test/requirements.txt
cd test && make -B
```

## Next steps

- Choose the instruction format and the ALU operations
- Write the ALU, accumulator and decoder, each with its own testbench
- Connect them in `project.v` and grow the cocotb test into a small program

See [`docs/info.md`](docs/info.md) for the datasheet page.
