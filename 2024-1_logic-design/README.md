# Logic Design

Seoul National University, Spring 2024.

Lab course on digital logic with Verilog: combinational circuits, sequential elements, counters, and a simple microprocessor. Each lab has Verilog modules, testbenches (`*_tb.v`) and a lab report, written with a lab partner.

## Contents

- [`lab01_half_full_adders`](lab01_half_full_adders/): half and full adders (report)
- [`lab02_comparators`](lab02_comparators/): 2-bit magnitude comparators (report)
- [`lab03_decoders_muxes`](lab03_decoders_muxes/): 74x139 decoder in behavioral, dataflow and structural styles, a larger decoder built from it, and multiplexers
- [`lab04_bcd_7segment`](lab04_bcd_7segment/): BCD to 7-segment decoder and a custom-glyph display decoder, each in three modeling styles with testbenches
- [`lab05_ripple_carry_alu`](lab05_ripple_carry_alu/): half and full adders, a ripple-carry adder and a small ALU
- [`lab06_latches_flipflops`](lab06_latches_flipflops/): RS latch, gated RS latch, RS flip-flop and an oscillator, with simulation screenshots
- [`lab07_counters`](lab07_counters/): frequency divider, counter and a two-digit counter driving 7-segment displays, with simulation screenshots
- [`lab08_final_project_microprocessor`](lab08_final_project_microprocessor/): a simple microprocessor with program counter, instruction memory, register file, ALU, data memory and control unit. The top-level `Microprocessor.v` that connects these modules was not kept, so this folder has the component modules, testbenches and report but does not build on its own.
