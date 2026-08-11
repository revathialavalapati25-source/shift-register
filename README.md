# 4-Bit Shift Register Using Verilog

## About

This project implements a **4-bit Serial-In Parallel-Out (SIPO) Shift Register** using Verilog HDL.

A shift register is a sequential circuit that stores binary data and shifts the stored bits from one position to another on every clock pulse.

## Working

A new serial bit enters from the right side of the register. On every positive edge of the clock, the existing bits shift one position to the left.

```text
Before:  Q3 Q2 Q1 Q0
After:   Q2 Q1 Q0 Serial_In
```

For example:

```text
0000 → 0001 → 0010 → 0101 → 1011 → 0110
```

The register is cleared to `0000` when reset is active.

## Inputs

* `clk` – Clock signal
* `reset` – Active-high reset
* `serial_in` – Serial data input

## Output

* `q[3:0]` – 4-bit parallel output

## Project Files

```text
4-bit-shift-register/
│
├── shift_register_4bit.v
├── shift_register_4bit_tb.v
└── README.md
```

## Simulation Output

```text
Reset=1 → Q=0000

Serial data:
1 → Q=0001
0 → Q=0010
1 → Q=0101
1 → Q=1011
0 → Q=0110
```

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

## Applications

Shift registers are used in:

* Serial-to-parallel data conversion
* Data storage
* Data transfer
* Digital communication
* Delay circuits
* FPGA and digital logic designs

## Learning Outcome

This project demonstrates:

* Sequential circuit design
* Flip-flop based data storage
* Serial data shifting
* Clock-driven operations
* Reset implementation
* Verilog testbench development

