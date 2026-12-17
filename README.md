# Cute Kernels

CUDA examples using CUTLASS 4.9, built with CMake and GNU Make.

## Requirements

- Git
- CMake 3.18 or newer
- GNU Make
- A CUDA toolkit and compatible NVIDIA GPU
- A C++17-compatible host compiler

## Setup

Clone the repository with its submodules:

```bash
git clone --recurse-submodules <repository-url>
cd cute_kernels
```

If the repository is already cloned, initialize CUTLASS with:

```bash
git submodule update --init --recursive
```

## Build and run

Build all CUDA executables:

```bash
make
```

Build one executable by its target name:

```bash
make hello_world
```

Run it from the build directory:

```bash
./build/hello_world
```

Clean all build outputs:

```bash
make clean
```

## Basic NT GEMM

Targets with compile-time modes use this Make syntax:

```text
make <target> [DEBUG|PROFILE]
```

Build and run the basic GEMM in `DEBUG` mode with optional `M N K` arguments:

```bash
make gemm_nt_nomma DEBUG
./build/gemm_nt_nomma 128 128 8
```

`DEBUG` is the default when no macro is specified. It runs the kernel once and compares its output with the CUTLASS host-reference GEMM.

Build and run the `PROFILE` path, which runs 100 timing iterations without the correctness check:

```bash
make gemm_nt_nomma PROFILE
./build/gemm_nt_nomma 128 128 8
```

Switching modes reconfigures and rebuilds the target in the same build directory.

## Add a CUDA program

Create a `.cu` file in `csrc/` with a `main` function. CMake automatically creates a target named after the file:

```text
csrc/my_kernel.cu -> my_kernel
```

Build and run it with:

```bash
make my_kernel
./build/my_kernel
```

Place shared headers in `include/` and include them by name:

```cpp
#include "my_header.cuh"
```

CUTLASS headers are also available directly:

```cpp
#include <cutlass/cutlass.h>
```
