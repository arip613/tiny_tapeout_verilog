# Planned CPU blocks (placeholders)

> **Not implemented yet.** These files are placeholders for the rest of the CPU. Each module has its ports but drives every output to 0. They aren't listed in `info.yaml`, so they're not part of the chip build. The plan below is a draft and will change as I design it.

## Draft plan

A small 4-bit accumulator CPU that fits in one Tiny Tapeout tile:

```mermaid
flowchart LR
  PC["Program counter<br/>src/counter.v<br/>(done)"] --> ADDR["uo_out: instruction address"]
  INSTR["ui_in: instruction"] --> DEC["Decoder<br/>decoder.v"]
  DEC --> ALU["ALU<br/>alu.v"]
  ACC["Accumulator<br/>accumulator.v"] --> ALU
  ALU --> ACC
  DEC -- "jump: load PC" --> PC
```

| Block | File | Status |
|---|---|---|
| Program counter | [`../src/counter.v`](../src/counter.v) | **Done**, tested in `test/counter_tb.v` and `test/test.py` |
| ALU | [`alu.v`](alu.v) | Placeholder |
| Accumulator | [`accumulator.v`](accumulator.v) | Placeholder |
| Instruction decoder | [`decoder.v`](decoder.v) | Placeholder |

The counter's `load` input is what will let the CPU jump: the decoder loads a new address into the program counter instead of counting up.
