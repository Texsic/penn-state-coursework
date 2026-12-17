# CMPEN 331: Computer Organization and Design
*Fall 2025*

How a processor is built, from MIPS assembly to a five-stage pipelined MIPS CPU written in Verilog and taken to a Zynq-7000 FPGA.

| Project | What Mohammad built | Tools |
|---|---|---|
| Final project: Pipelined MIPS CPU | A five-stage CPU in 28 Verilog modules with forwarding, hazard detection and stall logic; the extra credit version adds branches, jumps and most R-type instructions. Taken through implementation and bitstream generation for a Zybo Z7. | Verilog, Vivado, Zybo Z7 |
| Labs 3 to 5: Pipeline stages | The same CPU built one stage at a time (fetch and decode, execute and memory, write-back), each verified in simulation. | Verilog, Vivado |
| Lab 2: UTF-8 encoder | A MIPS program that converts 17 Unicode code points to UTF-8 using only masks and shifts. | MIPS assembly, MARS |
| Lab 1: Up/down counter | A 3-bit counter that steps 0 to 5 up or down and drives a seven segment display, with a testbench. | Verilog, Vivado |

**Code:** [code/](code/) has the pipelined CPU: 27 Verilog modules in `src/`, the testbench in `sim/` and the Zybo Z7 constraints. The course-provided instruction memory (test program) is not included.

## Figures

Final project: simulation waveform of the pipelined CPU.

![Final project simulation waveform](figures/final-project-waveform.png)

Final project: synthesized datapath schematic.

![Final project synthesized schematic](figures/final-project-schematic.png)

Lab 5: write-back stage simulation.

![Lab 5 write-back waveform](figures/lab5-writeback-waveform.png)

Lab 1: up/down counter simulation.

![Lab 1 counter waveform](figures/lab1-counter-waveform.png)

Lab 2: UTF-8 encoder output in MARS.

![Lab 2 UTF-8 encoder output](figures/lab2-utf8-output.png)
