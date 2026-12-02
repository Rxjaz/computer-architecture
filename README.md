# Computer Architecture — Verilog Activities

> **Course completed** (2026B semester). This repository is kept as a finished record and is no longer updated.

Class activities for the **Computer Architecture** course at CUCEI. Each activity designs and tests a digital component in **Verilog**, starting from basic logic and building up to a single-cycle MIPS processor running on an FPGA.

![Single-cycle MIPS adding two numbers and drawing the result on a VGA monitor](DE10-Lite/VGA_MIPS_Suma/preview.png)

## Activities

| # | Folder | Description | Report |
|---|--------|-------------|--------|
| 01 | [`01_Logic_Gates`](Activities/01_Logic_Gates) | Basic logic gates (AND, OR, NOT, NAND, NOR, XOR, XNOR) | [PDF](Reports/02_Compuertas%20l%C3%B3gicas.pdf) |
| 02 | [`02_16_Bits_FA`](Activities/02_16_Bits_FA) | Half adder → full adder → 4-bit → 16-bit ripple-carry adder | — |
| 03 | [`03_MUX6_1`](Activities/03_MUX6_1) | 6-to-1 multiplexer that selects between six arithmetic/logic operations | [PDF](Reports/03_MUX6_1.pdf) |
| 04 | [`04_ALU`](Activities/04_ALU) | 32-bit MIPS ALU (AND, OR, ADD, SUB, SLT, NOR) with zero flag | [PDF](Reports/04_MIPSALU.pdf) |
| 05 | [`05_RARO`](Activities/05_RARO) | ROM + RAM + ALU datapath driven by a 23-bit instruction ROM | [PDF](Reports/05_RARO_SUPREME.pdf) |
| 06 | [`06_BBVA`](Activities/06_BBVA) | 32×32 register bank + ALU datapath driven by a 20-bit instruction | — |
| 07 | [`07_SC_MIPS`](Activities/07_SC_MIPS) | Single-cycle MIPS running R-type instructions (`add`, `sub`, `and`, `or`, `slt`) | — |

There is also an introductory concepts report: [`01_Investigación de conceptos.pdf`](Reports/01_Investigaci%C3%B3n%20de%20conceptos.pdf).

Activities marked with **—** did not have a written report.

## DE10-Lite projects

Designs synthesized and tested on the Terasic DE10-Lite (MAX 10) board.

| Folder | Description |
|--------|-------------|
| [`VGA_Test`](DE10-Lite/VGA_Test) | First VGA test: 640×480 @ 60 Hz timing, eight vertical color bars with a white border |
| [`VGA_Frame`](DE10-Lite/VGA_Frame) | Displays a 320×200 image from an indexed framebuffer + 256-color palette in on-chip memory |
| [`VGA_MIPS_Suma`](DE10-Lite/VGA_MIPS_Suma) | The single-cycle MIPS from activity 07 adds two numbers set on the switches and draws the result on screen ([details](DE10-Lite/VGA_MIPS_Suma/README.md)) |

## Structure

```
.
├── Activities/   # Class activities, one folder per assignment
├── DE10-Lite/    # Tests and experiments on the DE10-Lite FPGA board
└── Reports/      # PDF reports for the activities
```

## Tools

- **Language:** Verilog HDL
- **Simulation:** ModelSim (Intel FPGA Starter Edition)
- **Synthesis:** Intel Quartus Prime Lite (DE10-Lite)

## Running a simulation

Every activity and DE10-Lite project includes a `sim.do` script for ModelSim. Run it from inside the folder, because the memory files are loaded with relative paths (`$readmemb`/`$readmemh`):

```bash
cd Activities/04_ALU
vsim -do sim.do
```

Folders with more than one testbench accept its name as an argument:

```bash
cd Activities/02_16_Bits_FA
vsim -do "do sim.do Victor_TB"   # Mario_TB (default), Raul_TB, Victor_TB

cd Activities/06_BBVA
vsim -do "do sim.do BR_TB"       # BBVA_TB (default), BR_TB
```

## Notes

- **Language:** this README is in English, but the source code, comments, file names and reports are in **Spanish**, as the course was taught in Spanish.
- **Naming:** some testbench and instance names (`Mario_TB`, `Raul_TB`, `Victor_TB`, `RARO`, `BBVA`, …) are in-class jokes, not references to real people or companies.

## Author

[@Rxjaz](https://github.com/Rxjaz) — Student at CUCEI, Universidad de Guadalajara.

---

*Academic project.*
