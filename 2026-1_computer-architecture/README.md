# Computer Architecture

Seoul National University, Spring 2026.

RISC-V from the instruction set down to the hardware: assembly programming, single-cycle and pipelined CPU design in Verilog, cache hierarchies, and performance optimization on a real RISC-V machine. Each folder has my code and a short report.

## Contents

- [`pa1_riscv_assembly`](pa1_riscv_assembly/): RISC-V assembly versions of given C programs (digit sum, Fibonacci, tree traversal)
- [`pa2_single_cycle_cpu`](pa2_single_cycle_cpu/): 64-bit single-cycle RISC-V CPU in Verilog for a subset of RV64I (ALU, instruction decoder, control unit, datapath)
- [`pa3_pipelined_cpu`](pa3_pipelined_cpu/): 5-stage pipelined RISC-V CPU with data forwarding, branch resolution and flushing for control hazards
- [`pa4_cache_simulator`](pa4_cache_simulator/): 2-level inclusive cache simulator in C (write-back, write-allocate, LRU and FIFO replacement) that replays Valgrind memory traces
- [`pa5_matmul_optimization`](pa5_matmul_optimization/): integer matrix multiplication (1024 × 4096 × 1024) tuned for a C910 RISC-V core using blocking and narrow-integer packing, single-threaded

Starter-code headers from the course are kept as provided.
