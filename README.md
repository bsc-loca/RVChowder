# RVChowder

This repository contans a port of the Microbenchmark Generator, included in the [Clammicrobench benchmark suite](https://github.com/clamchowder/Microbenchmarks), to the environment used by the [risc-v tests](https://github.com/riscv-software-src/riscv-tests) repository from [RISC-V International](https://riscv.org/), in turn based on the [RISC-V's proxy kernel](https://github.com/riscv-software-src/riscv-pk) runtime environment for baremetal.

The Microbenchmark Generator, written in C#, instantiates a set of benchmarks in Assembler+C language aimed at characterization of several parameters of a CPU (sizes of ROB buffer, LD/ST queues, BTB buffers, ...).

The repository includes the follwing modifications to the Microbenchmark Generator:
- All dependencies with Linux/POSIX have been removed, as the resulting Assembler/C files generated are to be executed in baremetal
- The datastructures originally allocated in dynamic memory have been moved to static memory, avoiding dependency on malloc(..).
- Region of interest of each benchmark has been instrumented with the stats(...) function used in the risc-v unit tests repository, enabling to obtain cycles and number of instructions, based on RISC-V's mcycle and minstret CSRs.
- Added an XML-based strategy for configuration of parameter ranges to be tested by each microbenchmark (see [AsmGen/test.json](AsmGen/tests.json)), enabling easier integration of the benchmark suite in automated environments (e.g., CI).
- Changes in the size and stride of the chasing pointer (latency list) being used by most benchmarks, in order to speed up execution of the benchmark in lesser powerful environments (e.g., RTL simulation), while keeping the high miss rate needed by each benchmark.
- Added environment files ([common](common), [env](env)) allowing to build binaries of the generated benchmarks targetting the runtime environment used by risc-v tests.
