# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def test_project(dut):
    dut._log.info("Start 4-bit comparator test")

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
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 1)

    dut._log.info("Testing all 256 combinations of A (0..15) and B (0..15)")

    for a in range(16):
        for b in range(16):
            # Pack B in upper nibble [7:4] and A in lower nibble [3:0]
            dut.ui_in.value = ((b & 0xF) << 4) | (a & 0xF)
            await ClockCycles(dut.clk, 1)

            exp_gt = 1 if a > b else 0
            exp_eq = 1 if a == b else 0
            exp_lt = 1 if a < b else 0
            expected_uo_out = (exp_lt << 2) | (exp_eq << 1) | exp_gt

            actual_uo_out = int(dut.uo_out.value)
            assert actual_uo_out == expected_uo_out, (
                f"Mismatch for A={a} ({a:04b}), B={b} ({b:04b}): "
                f"got uo_out={actual_uo_out:#04b} (expected {expected_uo_out:#04b}: "
                f"gt={exp_gt}, eq={exp_eq}, lt={exp_lt})"
            )

    dut._log.info("All 256 combinations passed!")
