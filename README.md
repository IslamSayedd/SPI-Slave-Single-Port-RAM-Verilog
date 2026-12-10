# 🔌 SPI-Slave-with-Single-Port-RAM-FPGA

**An FSM-based SPI slave connected to a single-port RAM, implemented on an FPGA with Vivado. Three FSM encodings (Gray, one-hot, sequential) are compared and the best one is chosen by post-implementation timing. The final design includes a debug core and a generated bitstream.**

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Design Description](#-design-description)
- [FSM Encoding Comparison](#-fsm-encoding-comparison)
- [Simulation](#-simulation)
- [FPGA Implementation](#-fpga-implementation)
- [Debugging with the Debug Core](#-debugging-with-the-debug-core)
- [Repository Structure](#-repository-structure)
- [Getting Started](#-getting-started)
- [Results](#-results)
- [Team](#-team)

---

## 🔍 Overview

This project implements an **SPI slave** that reads and writes a **single-port RAM** over the SPI interface. The slave is built as a finite state machine (FSM). The goal is to run at the highest possible clock frequency, so the FSM is implemented with three different state encodings and the one with the best setup/hold slack after implementation is selected.

**Main steps**

1. Design the SPI slave (FSM) and the single-port RAM in Verilog
2. Verify with a directed testbench in QuestaSim (RAM writes and reads through SPI, covering all state transitions)
3. Synthesize and implement the design in Vivado for each FSM encoding
4. Choose the best encoding from the post-implementation timing reports
5. Add a debug core and generate the bitstream

---

## 🧱 Design Description

### Top-level I/O

| Signal | Direction | Board connection |
|--------|-----------|------------------|
| `clk` | in | Board clock |
| `rst_n` | in | Switch |
| `SS_n` | in | Switch |
| `MOSI` | in | Switch |
| `MISO` | out | LED |

### Blocks

| Block | Description |
|-------|-------------|
| **SPI slave FSM** | Receives the serial command and data on `MOSI`, drives `MISO` for read responses |
| **Single-port RAM** | Stores data written through SPI and returns it on reads |

*Add the details from your project description: command format, data width, RAM depth and word width, and the state list.*

> **Reset note:** the original design uses an asynchronous active-low reset. If Vivado does not map the FSM or RAM correctly because of the asynchronous control signal, the reset is changed to be synchronous to the clock.

---

## 📊 FSM Encoding Comparison

The same FSM is implemented with three encodings. The best one is selected by comparing setup and hold slack after implementation.

| Encoding | WNS (setup) | WHS (hold) | LUTs | FFs | Max frequency |
|----------|-------------|------------|------|-----|---------------|
| Gray | | | | | |
| One-hot | | | | | |
| Sequential | | | | | |

**Selected encoding:** *fill in, with the reason.*

---

## 🧪 Simulation

- **Tool:** QuestaSim
- **Testbench:** directed, it writes and reads the RAM through the SPI interface and checks the state transitions
- **Do file:** `sim/run.do` runs the full simulation

*Add waveform screenshots here, with the inputs and outputs visible:*

```markdown
![Simulation waveform](docs/images/waveform_write_read.png)
```

---

## 🛠 FPGA Implementation

**Tool:** Vivado · **Device:** *fill in (for example the board and part number)*

For each encoding, the report includes:

- Elaborated and synthesized schematics
- Synthesis report showing the encoding used
- Timing report and the highlighted critical path
- Utilization report
- Post-implementation timing report
- Device view

The constraints file (`.xdc`) maps `rst_n`, `SS_n` and `MOSI` to switches and `MISO` to an LED.

---

## 🔎 Debugging with the Debug Core

After the best encoding is chosen, a debug core (ILA) is added so these signals can be analyzed on hardware:

`MISO` · `MOSI` · `SS_n` · `rst_n` · `clk`

The bitstream is then generated from this final design.

---

## 📂 Repository Structure

*Adjust to match your upload.*

```
.
├── README.md
├── docs/
│   ├── Project_Report.pdf
│   └── images/                 # Waveforms, schematics, timing and utilization snippets
├── rtl/
│   ├── spi_slave.v
│   ├── ram.v
│   └── top.v                   # SPI wrapper (slave + RAM)
├── tb/
│   └── spi_tb.v
├── sim/
│   └── run.do
├── constraints/
│   └── top.xdc                 # Switch and LED pin assignments
├── netlist/
└── bitstream/
    └── top.bit
```

---

## 🚀 Getting Started

### Simulate

```bash
cd sim
vsim -c -do run.do
```

### Build in Vivado

1. Create a project and add the files in `rtl/` and `constraints/top.xdc`
2. Set the FSM encoding (Gray, one-hot or sequential) in the synthesis settings, or in the RTL
3. Run synthesis and implementation, then check the timing and utilization reports
4. Add the debug core to the best-performing version and generate the bitstream
5. Program the board with `bitstream/top.bit`

---

## 📈 Results

| Item | Result |
|------|--------|
| Best encoding | |
| Achieved clock frequency | |
| Setup / hold slack | |
| Critical warnings / errors | None, bitstream generated successfully |

---

## 👥 Team

| Name |
|------|
| *Member 1* |
| *Member 2* |
| *Member 3* |

---

## 📜 License

Developed for educational purposes. Add a license before making the repository public.
