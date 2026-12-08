# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0
#
# Tests the program counter (counter.v) through the Tiny Tapeout pins.
# Same steps as counter_tb.v: reset, count, pause, wrap around, load.
# Inputs change on the falling edge and outputs are checked on the falling edge,
# so each check sees exactly the rising edges in between.

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge

LOAD = 1 << 4
ENABLE = 1 << 5


async def check_after(dut, cycles, expected, label):
    await ClockCycles(dut.clk, cycles, rising=False)
    dut._log.info(f"{label}: uo_out = {int(dut.uo_out.value)}")
    assert dut.uo_out.value == expected, f"{label}: expected {expected}, got {int(dut.uo_out.value)}"


@cocotb.test()
async def test_program_counter(dut):
    dut._log.info("Start")

    # Set the clock period to 10 us (100 KHz)
    clock = Clock(dut.clk, 10, unit="us")
    cocotb.start_soon(clock.start())

    # Reset
    dut._log.info("Reset")
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    await FallingEdge(dut.clk)
    assert dut.uo_out.value == 0, "reset: counter should be 0"
    dut.rst_n.value = 1

    # Count up 5 times
    dut.ui_in.value = ENABLE
    await check_after(dut, 5, 5, "count to 5")

    # Enable low: the count holds
    dut.ui_in.value = 0
    await check_after(dut, 3, 5, "paused")

    # 11 more counts: 5 + 11 = 16 wraps around to 0
    dut.ui_in.value = ENABLE
    await check_after(dut, 11, 0, "wraparound")

    # Load wins over enable
    dut.ui_in.value = ENABLE | LOAD | 9
    await check_after(dut, 1, 9, "load 9")

    # Count on from the loaded value
    dut.ui_in.value = ENABLE
    await check_after(dut, 2, 11, "count from 9")
