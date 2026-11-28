# From Assembly to C

An executable, guided laboratory exploring how a practical high-level systems
language can emerge from assembly-language foundations.

## Project contract

**The maintainer builds the lab; the learner uses it.**

The learner is not expected to implement the interpreters, compilers, runtimes,
or supporting infrastructure. The maintainer supplies working artifacts,
source code, reproducible build/run instructions, explanations, and checkpoints.
Learner activities focus on running programs, reading and tracing code, observing
behavior, and optionally experimenting with supplied examples.

## Premise

Imagine that C and its descendants do not exist. We have a modern x86-64
computer, NASM, a text editor, and the motivation to make programming more
productive than writing assembly directly.

We will evolve a sequence of small languages and their implementation tools,
using the historical B-to-C transition as an intellectual and pedagogical
reference.

This is **not** a claim to reproduce Dennis Ritchie's exact source code,
toolchain, machine, or chronology. The target machine and implementation
constraints are modern; historical parallels and departures will be documented.

## Initial technical baseline

- Host: Windows 11, with the existing Ubuntu x86-64 Hyper-V virtual machine.
- Working environment: Ubuntu Linux.
- Architecture/ABI: x86-64 Linux.
- Assembler: NASM.
- Linker: GNU ld (used as a linker, not as a compiler).
- Editor: Visual Studio Code.
- Shell and automation: Bash scripts for setup, build, and test orchestration.
- Emulator: QEMU only where a lesson genuinely requires emulation.

We will begin with hosted Linux executables rather than a custom bootloader or
operating system. This keeps the focus on language design, implementation,
runtime representation, and compilation.

## Non-negotiable implementation constraint

The language implementation artifacts (interpreters, compilers, and runtimes)
will be written in NASM assembly. We will not use an existing high-level
language compiler or implementation language to create them.

Shell scripts may orchestrate tools and tests; they are not language
implementations. The assembler and linker are permitted foundational tools.
Any additional tool must be justified and documented.

## Learning model

Each stage should include, as applicable:

1. A working, inspectable implementation supplied by the maintainer.
2. A concise explanation of the problem that motivates the next capability.
3. Exact repository paths and commands.
4. Expected output and ways to verify the result.
5. Guided source walkthroughs, including relevant assembly concepts.
6. A checkpoint recording what works, what changed, and what comes next.

The learner should be able to follow the lab without having to fill in missing
implementation work.

## Repository layout

    courses/              Supporting technical courses (separate from generations)
      nasm-x86-64/         NASM and x86-64 foundation course
    docs/                 Project design, decisions, historical notes
    environment/          Ubuntu setup and verification
    generations/          Language generations and their implementations
    lessons/              Generation-specific learner lessons
    progress/             Checkpoints, status, and next steps
    references/           Bibliography and source notes
    scripts/              Setup, build, run, and test orchestration

## Current status

**G0 and G1 are complete and validated.** The learner validated G0 on the
Ubuntu VM; GitHub Actions run #22 passed the expanded G0 suite on Ubuntu 24.04
with NASM 2.16.01. G1 W1 v0.1 passed its complete positive/negative regression
suite in CI and on the learner's Ubuntu 26.04.1 / NASM 3.01 VM.

**The next learning track is the separate NASM and x86-64 course.** Module 01
is available under courses/nasm-x86-64/. It establishes NASM source structure,
directives, labels, sections, the assemble/link/load stages, and a minimal
Linux x86-64 executable. The remaining modules will build toward reading the
G1 interpreter. G2 implementation is deliberately paused until this course
has established the required assembly foundation.

Start with [the NASM course](courses/nasm-x86-64/README.md), then continue
with [Module 01](courses/nasm-x86-64/01-nasm-foundations.md).

The completed generation lessons remain available:
[Lesson G0.01](lessons/G0/01-program-lifecycle.md),
[Lesson G0.02](lessons/G0/02-memory-and-data-representation.md),
[Lesson G0.03](lessons/G0/03-reliable-linux-io.md),
[Lesson G0.04](lessons/G0/04-integer-to-decimal.md),
[Lesson G0.05](lessons/G0/05-decimal-input-parsing.md), and
[Lesson G1.01](lessons/G1/01-first-word-language.md).

See [the project charter](docs/PROJECT_CHARTER.md),
[architecture and stage plan](docs/ARCHITECTURE.md),
[technical decisions](docs/DECISIONS.md),
[environment baseline](environment/README.md),
[historical notes](references/HISTORICAL_NOTES.md), and
[progress log](progress/PROGRESS.md).
