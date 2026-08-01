# 2:1 Multiplexer Verification using SystemVerilog

## Project Description

This project verifies the functionality of a 2:1 Multiplexer using a SystemVerilog testbench. The verification was performed using EDA Playground by applying different input combinations and comparing the DUT output with the expected output. The simulation results and waveform confirm the correct operation of the multiplexer.

---

## DUT Functionality

The Design Under Test (DUT) is a 2:1 Multiplexer with three inputs (`a`, `b`, and `sel`) and one output (`y`).

- When `sel = 0`, the output `y` follows input `a`.
- When `sel = 1`, the output `y` follows input `b`.

---

## Verification Approach

The verification environment includes:

- DUT instantiation
- Input stimulus generation
- Expected output calculation
- PASS/FAIL checking
- Simulation output display
- Waveform generation using `$dumpfile` and `$dumpvars`

The output of the DUT is compared with the expected value for each test case to verify correct functionality.

---

## Test Scenarios

| Test Case | A | B | SEL | Expected Output |
|-----------|---|---|-----|-----------------|
| 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 1 |
| 3 | 0 | 1 | 1 | 1 |
| 4 | 1 | 1 | 1 | 1 |

---

## Simulation Result

The simulation completed successfully, and all four test cases passed.

Example Output:

```text
----------------------------------------------------
Time    A   B   SEL   Y   Expected   Result
----------------------------------------------------
10 ns   0   0    0    0      0       PASS
20 ns   1   0    0    1      1       PASS
30 ns   0   1    1    1      1       PASS
40 ns   1   1    1    1      1       PASS
----------------------------------------------------
Simulation Completed
----------------------------------------------------
```
