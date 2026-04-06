# SemiRISC-32

A 32-bit semi-RISC CPU designed and implemented in VHDL, simulated using Quartus II. The processor features a custom datapath, FSM-based control unit, and a modular component hierarchy built from the ground up.

## Overview

SemiRISC-32 is a fully functional 32-bit processor built entirely in VHDL. The CPU executes instructions over a 3-state pipeline (fetch, decode, execute) and supports a custom instruction set including arithmetic, logic, memory, shift, and branch operations. The design is modular — every component from the full adder up to the top-level CPU is its own VHDL file.

## Architecture

The CPU is broken into three main subsystems that get wired together in `cpu1.vhd`:

* **Datapath** — handles all data movement, register storage, ALU computation, and memory access
* **Control Unit** — FSM that decodes instructions and drives control signals
* **Reset Circuit** — synchronous reset with a 3-cycle stabilization delay before execution begins

The instruction memory is a MegaCore-generated synchronous RAM initialized via a `.mif` file. A separate data memory handles runtime load/store operations.

## Supported Instructions

|Instruction|Description|
|-|-|
|LDAI / LDBI|Load immediate into register A or B|
|LUI|Load upper immediate into A|
|STA / STB|Store A or B to data memory|
|LDA / LDB|Load A or B from data memory|
|CLRA / CLRB|Clear register A or B|
|ADD|A = A + B|
|SUB|A = A - B|
|ADDI|A = A + immediate|
|ANDI|A = A AND immediate|
|ORI|A = A OR immediate|
|INCA / DECA|Increment or decrement A by 1|
|ROL / ROR|Rotate A left or right by 1 bit|
|JMP|Unconditional jump|
|BEQ|Branch if zero flag set|
|BNE|Branch if zero flag not set|

## File Structure

```
├── cpu1.vhd              # Top-level CPU integration
├── CPU\_TEST\_Sim.vhd      # Simulation testbench wrapper
├── datapath.vhd          # Full datapath implementation
├── Control\_New.vhd       # FSM control unit
├── reset\_circuit.vhd     # Reset and stabilization logic
├── ALU.vhd               # Arithmetic and logic unit
├── adder32.vhd           # 32-bit adder
├── adder16.vhd           # 16-bit adder
├── adder4.vhd            # 4-bit adder
├── fulladd.vhd           # Single-bit full adder
├── add.vhd               # PC incrementer
├── system\_memory.vhd     # MegaCore instruction memory
├── data\_mem.vhd          # Runtime data memory
├── register32.vhd        # 32-bit general purpose register
├── PC.vhd                # Program counter
├── mux2to1.vhd           # 2-to-1 multiplexer
├── mux4to1.vhd           # 4-to-1 multiplexer
├── LZE.vhd               # Lower zero extend
├── UZE.vhd               # Upper zero extend
├── RED.vhd               # 8-bit address extraction
└── system\_memory.mif     # Instruction memory initialization file
```

## How It Works

The CPU runs on two clocks — a faster memory clock and a slower CPU clock (at least 2x slower). On every CPU clock cycle the FSM advances one state:

* **T0 (Fetch)** — instruction memory output is latched into the IR register
* **T1 (Decode)** — PC increments by 1, control signals are set based on the opcode
* **T2 (Execute)** — register writes, ALU operations, and memory accesses complete

On reset, the PC is cleared and the control unit is held in T0 for 3 clock cycles before execution begins, giving the synchronous memory time to output valid data.

## Running the Simulation

1. Open the project in Quartus II
2. Set `CPU\_TEST\_Sim.vhd` as the top-level entity
3. Edit `system\_memory.mif` with the instructions you want to run
4. Run functional simulation and observe the waveform output
5. Check `outA`, `outB`, `outIR`, `outPC`, and `T\_Info` to verify correct execution

## Notes

* Memory is word-addressed (32 bits per word), so the PC increments by 1 per instruction rather than 4
* The instruction memory holds 64 words — more than enough for small test programs

