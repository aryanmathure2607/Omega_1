# Omega CPU: A Custom Pipelined RISC Processor

This project implements a custom 5-stage pipelined RISC CPU architecture designed in Verilog. All source files are uploaded to this repository for open development, simulation, and synthesis using Vivado.

---

## 🧠 Project Overview

* **Architecture**: 5-stage pipeline

  * **IF**: Instruction Fetch
  * **ID**: Instruction Decode / Register Fetch
  * **EX**: Execute / ALU Operations
  * **MEM**: Memory Access
  * **WB**: Write Back

* **Design Language**: Verilog HDL

* **Tools Used**: Xilinx Vivado 2023.x or later

---

## 🔧 Features

* 32-bit custom instruction set (RISC-style)
* Fully pipelined datapath with five stages
* Hazard detection and data forwarding logic
* ALU supporting arithmetic, logic, shift operations
* Register file with 2-read, 1-write architecture
* Modular design for instruction fetch, decode, execute, memory, and writeback

---

## 📂 Source Files

All Verilog modules are included in this repo. Below is a breakdown:

| File                                                        | Description                                            |
| ----------------------------------------------------------- | ------------------------------------------------------ |
| `OMEGA_datapath.v`                                          | Top-level datapath interconnecting all pipeline stages |
| `Instruction_fetch.v`, `ADD_4_PC.v`, `PC.v`                 | Instruction Fetch stage modules                        |
| `Instruction_Memory.v`, `DecodeUnit.v`, `Control_Unit.v`    | Instruction Decode and Control modules                 |
| `regfile.v`, `ID_RR.v`, `RR_EX.v`                           | Register fetch and intermediate pipeline stages        |
| `ALU.v`, `ALU_Source_Control.v`, `ALU_FORWARDING_MUX.v`     | ALU and forwarding logic                               |
| `EX_MEM.v`, `MEM_WB.v`, `memory.v`, `data_memory.v`         | Memory and pipeline registers                          |
| `MUX_IF.v`, `MUX_RR.v`, `WB_MUX.v`                          | Multiplexers for operand selection                     |
| `Forwarding_unit.v`, `EX_ADD_SIGNEXT.v`, `DECODE_JMP_NEW.v` | Utility logic                                          |

---

## ▶️ How to Use

### 1. Create a New Vivado Project

If not using `.xpr`, create a new Vivado project and:

* Set project type to RTL
* Add all `.v` files from this repo
* Set the top module to `OMEGA_datapath` or your CPU's top module

### 2. Simulate or Synthesize

* Add a testbench (optional)
* Run behavioral simulation to verify correctness
* Run synthesis and implementation (if targeting FPGA)

---

## 📊 Potential Extensions

* Add branch prediction
* Integrate instruction/data cache
* Support interrupts or exception handling
* Extend instruction set to include multiply/divide

---

## 🧑‍💻 Author

**Aryan Mathure**
BITS Pilani, K.K. Birla Goa Campus
[GitHub](https://github.com/aryanmathure2607) | [LinkedIn](https://linkedin.com/in/aryanmathure)

---

## 🪪 License

This repository is released for academic and learning purposes. Contributions welcome.
