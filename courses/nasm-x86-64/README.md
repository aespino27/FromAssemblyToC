# NASM and x86-64 for Systems Programming

A focused assembly-language course supporting the From Assembly to C project.
Its purpose is to make the learner comfortable reading, tracing, and reasoning
about the NASM implementation of G1 and later generations.

This is a separate learning track. It does not replace or modify the language
generations.

## Scope

Target: x86-64 Linux user space, ELF64, NASM syntax, and the System V AMD64
calling convention.

1. **NASM source fundamentals** — source structure, directives, labels,
   sections, constants, comments, instructions, assembling and linking.
2. **Registers and integer data** — general-purpose registers, register
   widths, integer representation, immediates, and memory operands.
3. **Addressing and memory** — effective addresses, pointers at machine level,
   indexed addressing, arrays, and data layout.
4. **Arithmetic, flags, and branches** — arithmetic instructions, CMP,
   condition flags, signed versus unsigned conditions, and conditional jumps.
5. **The stack and procedures** — CALL, RET, PUSH, POP, stack discipline,
   return addresses, and stack frames.
6. **Linux x86-64 system calls** — syscall numbers, argument/return registers,
   process I/O, and process termination.
7. **The System V AMD64 ABI** — argument registers, return values,
   caller-/callee-saved registers, alignment, and calling NASM routines.
8. **Reading the interpreter** — tracing the G1 lexer, parser, symbol table,
   instruction records, VM dispatch, and runtime handlers.

The course deliberately excludes 16-bit real mode, BIOS boot, protected-mode
transitions, kernel development, SIMD, floating-point instruction sets, and
microarchitecture. Those topics are not prerequisites for understanding this
project's current implementation.

## How to use the course

Work through the modules in order. Each module provides explanations,
instruction-level examples, complete runnable programs, exact build/run
commands, expected output, guided tracing, and a checkpoint connecting the
topic to G0/G1 source.

G0 already introduced several of these concepts through working programs.
This course makes the assembly language itself explicit and systematic. It
will revisit familiar material where necessary, but will not assume that
having run a program means its implementation is already understood.

## Environment

Primary learner environment: Ubuntu x86-64, NASM 3.01, GNU ld 2.46,
GDB 17.1 (optional).

CI compatibility target: Ubuntu 24.04, NASM 2.16.x, GNU ld 2.42.

GDB is used only where it materially helps inspect execution. The course labs
do not require the learner to write assembly or debug independently to pass.

## Course status

| Module | Subject | Status |
|---|---|---|
| 01 | NASM source fundamentals | Available |
| 02 | Registers and integer data | Planned |
| 03 | Addressing and memory | Planned |
| 04 | Arithmetic, flags, and branches | Planned |
| 05 | Stack and procedures | Planned |
| 06 | Linux x86-64 system calls | Planned |
| 07 | System V AMD64 ABI | Planned |
| 08 | Reading the G1 interpreter | Planned |

Start with [Module 01](01-nasm-foundations.md).

## Relationship to the main project

- generations/G0/ and generations/G1/ remain the executable generation
  artifacts.
- lessons/G0/ and lessons/G1/ remain the generation-specific lessons.
- courses/nasm-x86-64/ contains the separate assembly course.
- scripts/build-nasm-course.sh and scripts/test-nasm-course.sh build and
  test the course examples independently of G0 and G1.

Completing this course is the learning prerequisite for resuming G2 work. G1
remains frozen and independently testable while the course is in progress.
