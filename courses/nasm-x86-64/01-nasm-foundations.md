# Module 01 — NASM Source Fundamentals

## Why this module exists

G0 let you build and run NASM programs. That established a working baseline,
but it did not necessarily teach you how to read NASM source fluently. G1 is a
much larger assembly program: before following its lexer and parser, we need
to be comfortable identifying the parts of an assembly source file and
understanding how NASM turns it into an object file.

This module is an orientation and foundation, not a test of what you should
already know. Some concepts will be familiar from G0; the goal is to make
their meaning explicit.

## Learning objectives

By the end, you should be able to distinguish NASM directives from CPU
instructions; recognize labels, sections, constants, and data declarations;
explain the roles of NASM, GNU ld, and the Linux process loader; follow a
small program from source to object file to executable; and identify the
entry point and the basic Linux write and exit syscalls.

You are not expected to memorize every directive or instruction.

## 1. The source file is not a list of CPU instructions

Open:

courses/nasm-x86-64/examples/01_source_anatomy.asm

A NASM source file contains several kinds of statements:

- **Instructions** describe operations the processor executes, such as
  mov, add, and syscall.
- **Directives** tell NASM how to organize or interpret the source. Examples
  include section, global, and equ. Directives are assembler instructions;
  the CPU does not execute them.
- **Labels** give names to locations. A label can identify an instruction
  address or a position in data.
- **Data declarations** reserve or emit bytes. For example, db emits literal
  bytes into the output section.
- **Comments** begin with a semicolon and are ignored by NASM.

Keep asking: "is this something NASM processes, or something the CPU executes
later?"

## 2. Read the supplied program

The example writes one line to standard output and exits. Its behavior is
intentionally simple so the source structure, rather than the algorithm, is
the subject.

### Source walkthrough

- global _start exports the entry symbol so the linker can use it.
- section .data begins an initialized-data section.
- message db ... emits the message bytes.
- message_len equ $ - message defines a constant equal to the distance
  between the current assembly location ($) and the message's start.
- section .text begins the code section.
- _start: marks the entry-point address.
- mov eax, 1 places Linux x86-64 syscall number 1 (write) in RAX.
  Writing EAX also clears the upper 32 bits of RAX in 64-bit mode.
- mov edi, 1 selects file descriptor 1 (standard output).
- lea rsi, [rel message] requests the address of the message using
  RIP-relative addressing and puts it in RSI.
- mov edx, message_len supplies the byte count.

Because the instruction is in .text and message is in .data, NASM cannot
resolve the final relative displacement while assembling the object file.
It records an ELF relocation for the linker. GNU ld resolves that relocation
when it lays out the executable. NASM 3.x may report this as a
"32-bit relative section-crossing relocation" warning. This is expected for
this separate-section reference; it is not a broken address or an instruction
error. The build script leaves warnings visible but does not promote this
specific normal link-time situation into a fatal build failure.
- syscall enters the kernel to perform the requested operation.
- The second syscall uses number 60 (exit) and status 0.

The syscall register convention is introduced here only to make this example
understandable. Module 06 will cover it systematically.

## 3. Build and run

From the repository root:

    bash scripts/build-nasm-course.sh
    ./build/nasm-course/01_source_anatomy

Expected output:

    NASM source becomes an executable.

The program should return exit status 0.

Run its regression test:

    bash scripts/test-nasm-course.sh

Expected final line:

    All NASM course checks passed.

## 4. The three stages

The build script performs two tool operations:

1. nasm -f elf64 translates the NASM source into an ELF64 relocatable
   object file.
2. ld links that object file into a Linux executable.

Linux then loads the executable when you run it. These are separate jobs:

| Tool | Responsibility |
|---|---|
| NASM | Assembles source into machine-code/data sections in an object file |
| GNU ld | Links object files, resolves symbols and produces an executable |
| Linux loader/kernel | Loads the executable and starts the process |

GCC is not involved. No C compiler or C runtime is needed.

## 5. Optional inspection

You can inspect the generated files without changing them:

    file build/nasm-course/01_source_anatomy.o
    file build/nasm-course/01_source_anatomy
    readelf -h build/nasm-course/01_source_anatomy
    objdump -d -Mintel build/nasm-course/01_source_anatomy

These commands are optional. Their output will be useful later, but you do
not need to understand every field or disassembly line yet.

## Checkpoint

The important distinction is:

- NASM directives organize the source and guide assembly.
- Labels name locations.
- Instructions become operations the processor executes.
- NASM assembles; ld links; Linux loads and runs.

This is enough for Module 01. The next module will examine the registers used
by these instructions and how values of different widths are represented.
