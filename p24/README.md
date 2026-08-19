# Binary-to-BCD Converter

## 📌 Project Overview

This project implements a **Binary-to-BCD (Binary Coded Decimal) Converter** using Verilog HDL.

The circuit converts an 8-bit binary number into its equivalent BCD representation using the **Double Dabble (Shift-and-Add-3)** algorithm.

## 🎯 Objectives

* Convert an 8-bit binary number into BCD.
* Design the converter using Verilog HDL.
* Verify the design using a Verilog testbench.
* Observe and verify the simulation output.

## ⚙️ Specifications

| Parameter  | Description                        |
| ---------- | ---------------------------------- |
| Input      | 8-bit Binary                       |
| Output     | 12-bit BCD                         |
| Algorithm  | Double Dabble                      |
| HDL        | Verilog                            |
| Simulation | Icarus Verilog / ModelSim / Vivado |

The 12-bit BCD output contains three BCD digits:

```text
BCD[11:8]  → Hundreds
BCD[7:4]   → Tens
BCD[3:0]   → Units
```

## 🔢 Example

For binary input:

```text
11001000
```

Decimal value:

```text
200
```

BCD output:

```text
0010 0000 0000
```

Therefore:

```text
Binary = 11001000
BCD    = 0010_0000_0000
```

## 🧠 Working Principle

The design uses the **Double Dabble algorithm**:

1. Start with the binary input.
2. Shift the binary value from left to right.
3. Before each shift, check each BCD digit.
4. If a BCD digit is 5 or greater, add 3.
5. Continue until all binary bits have been processed.
6. The final result is the BCD representation.

## 📁 Project Files

* `binary_to_bcd.v` — Main Verilog design.
* `binary_to_bcd_tb.v` — Testbench for verification.
* `simulation_output.txt` — Expected simulation results.

## ▶️ Simulation Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o binary_to_bcd_sim binary_to_bcd.v binary_to_bcd_tb.v
```

Run the simulation:

```bash
vvp binary_to_bcd_sim
```

## 📊 Expected Result

Example test cases:

| Binary Input | Decimal | BCD Output       |
| ------------ | ------: | ---------------- |
| `00000000`   |       0 | `0000_0000_0000` |
| `00001001`   |       9 | `0000_0000_1001` |
| `00010010`   |      18 | `0000_0001_1000` |
| `01100100`   |     100 | `0001_0000_0000` |
| `11001000`   |     200 | `0010_0000_0000  |
| `11111111`   |     255 | `0010_0101_0101` |

## 🚀 Applications

Binary-to-BCD converters are commonly used in:

* Digital clocks
* Digital meters
* Calculators
* Seven-segment displays
* Embedded systems
* Digital measurement systems

## 👩‍💻 Author

**Binary-to-BCD Converter – Verilog HDL Project**

## 📜 License

This project is intended for educational purposes.
