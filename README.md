# Silicon-Grade Programmable UART Transceiver SoC Subsystem

## Project Microarchitecture Overview
An industrial-grade, full-duplex UART communication IP peripheral subsystem designed using structural Verilog hierarchies. The design incorporates advanced synchronization logic and memory buffering to handle high-performance embedded systems data rates.

### Primary Features
* **Baud Rate Matrix Engine:** Software-programmable control registers supporting dynamic switching between standardized communication speeds (9600 to 115200 bps).
* **Dual-Port FIFO Buffers:** Twin, independent 8-byte deep circular memory queues utilizing read/write ring pointer management arrays to process burst-rate processor payloads without packet data drops.
* **Flow Control Layer:** Physical CTS/RTS hardware handshaking infrastructure to automatically regulate transmission link pathways based on buffer depths.
* **Error Containment & Telemetry Block:** Hardware-level parity insertion (Even/Odd) and framing alignment verification linked to an active Interrupt Request (IRQ) line.

## System Files
* `uart_master_top.v` - Main System-on-Chip Top-Level Integration Core.
* `uart_master_soc_tb.v` - Hardware Stress-Testing Simulation Verification Bench.
* `verify_system.py` - Automated Python Verification Report Engine.

## Verification Toolchain Instructions
To compile and functionally verify this subsystem core locally on your laptop:
1. Compile the matrix layout: `iverilog -o uart_master_core.vvp uart_master_top.v uart_master_soc_tb.v`
2. Run the simulation generator: `vvp uart_master_core.vvp`
3. Execute the automated test report suite: `python verify_system.py`
4. Launch the waveform plots: `gtkwave uart_silicon_master.vcd`
5.