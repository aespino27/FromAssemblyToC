## 2026-11-28 — NASM course script permissions corrected

The two NASM course shell scripts were initially committed without Git's
executable file mode. Updated the repository tree so
`scripts/build-nasm-course.sh` and `scripts/test-nasm-course.sh` are stored
as mode 100755, matching the existing G0/G1 scripts. A fresh Git checkout or
pull on a normal Linux filesystem should now preserve their executable bit;
learners can invoke them directly with `./scripts/...`.

## 2026-11-28 — NASM 3.x relocation warning corrected

The learner reported that Module 01 failed with "32-bit relative
section-crossing relocation". Root cause: the course build script used
NASM's -Werror while the example intentionally references a .data symbol
from .text using RIP-relative addressing. NASM emits an ELF relocation for
the linker to resolve; with all warnings enabled, NASM 3.x reports this
condition, and -Werror incorrectly made it fatal.

Corrected scripts/build-nasm-course.sh to keep -Wall diagnostics visible
without globally promoting warnings to errors. Updated Module 01 to explain
why the linker resolves this relocation. The example's addressing and memory
layout remain unchanged.

Validation on the learner's NASM 3.01 VM is pending after this correction;
the course CI should be rerun against NASM 2.16.x.

## 2026-11-28 — NASM foundation course opened

The learner identified a gap between successfully running the G0/G1 programs
and being comfortable reading the NASM implementation. In response, a
separate supporting course was created under courses/nasm-x86-64/ rather than
mixing assembly instruction with the language generations.

Added:
- courses/nasm-x86-64/README.md — course scope, eight-module syllabus,
  environment, and status.
- courses/nasm-x86-64/01-nasm-foundations.md — first guided module.
- courses/nasm-x86-64/examples/01_source_anatomy.asm — complete runnable
  NASM example.
- scripts/build-nasm-course.sh and scripts/test-nasm-course.sh.
- .github/workflows/nasm-course.yml — independent CI workflow.

Module 01 introduces NASM source structure, directives, labels, sections,
data declarations, the NASM/ld/Linux roles, and a minimal Linux x86-64
program. The course will continue through registers, memory addressing,
flags and branches, stack/procedures, Linux syscalls, the System V AMD64 ABI,
and guided reading of the G1 interpreter.

**Status:** GitHub Actions run #4 passed on Ubuntu 24.04 with NASM 2.16.x.
The example assembled, linked, ran, produced the expected output, and exited
successfully. An earlier run exposed a script invocation issue; the test
harness was corrected to invoke the build script through Bash, and the
subsequent run passed. The local execution environment used by the maintainer
in this session does not have NASM installed, so there was no separate local
assembly run. The learner's NASM 3.01 VM validation remains pending.

**G2 is paused.** G1 remains complete, frozen, and independently testable.
Resume G2 only after the NASM course has covered the mechanisms needed to
follow the G1 implementation.

## 2026-11-28 — G1 learner validation passed

The learner ran the complete G1 build and regression suite on the primary
Ubuntu 26.04.1 LTS / x86-64 VM with NASM 3.01 and reported:
**All G1 checks passed.**

G1 W1 v0.1 is now validated in both environments:
- GitHub Actions: Ubuntu 24.04, NASM 2.16.01, GNU ld 2.42.
- Learner VM: Ubuntu 26.04.1, NASM 3.01, GNU ld 2.46.

G0 and G1 are complete. No further learner action is required before G2
is ready. The next maintainer task is to define G2's language delta and
implementation plan, preserving G1 as a frozen, independently runnable
baseline.

## 2026-11-20 — G1 W1 v0.1 passed CI

GitHub Actions run #44850709283 passed on Ubuntu 24.04 with NASM 2.16.01
and GNU ld 2.42. The interpreter assembled and linked, then all positive
and negative regression cases passed. The test log ends with
**All G1 checks passed.**

The initial CI attempt exposed a missing parser macro and then a reversed
symbol-table copy direction. Both were corrected; the final run passed with
no assembler warnings. The G1 learner lab is now ready for validation on the
learner's primary Ubuntu 26.04.1 / NASM 3.01 environment.

## 2026-11-20 — G1 W1 interpreter implementation committed; CI pending

Implemented `generations/G1/w1_interpreter.asm` in NASM:
- Bounded 4096-byte stdin source reader.
- ASCII lexer with identifiers, keywords, punctuation, decimal literals, and
  UINT64_MAX overflow detection.
- One-scope symbol table with duplicate/undeclared-name checks.
- Recursive-descent parser for the W1 v0.1 grammar and operator precedence.
- Direct-threaded 16-byte instruction generation.
- NASM VM handlers for constants, variables, arithmetic, print, and halt.
- Unsigned decimal output and controlled diagnostics.

Added `scripts/build-g1.sh`, `scripts/test-g1.sh`,
`.github/workflows/g1.yml`, and learner-facing
`lessons/G1/01-first-word-language.md`. Updated the G1 and top-level READMEs.

The regression suite covers arithmetic precedence, associativity, nested
expressions, reassignment, zero initialization, UINT64_MAX, wraparound,
malformed input, duplicate/undeclared variables, division by zero, identifier
and source limits, and the 64-variable limit.

**Validation status:** implementation and test harness are committed, but
the NASM assembler and runtime tests have not yet been confirmed by CI.
Do not mark G1 runnable until the dedicated G1 workflow passes and any
failures are corrected.

# Progress Log

## 2026-11-20 — Learner toolchain baseline updated

The learner confirmed the actual VM toolchain:
- Ubuntu 26.04.1 LTS, x86-64
- NASM 3.01
- GNU ld 2.46
- GCC 15.2.0
- GDB 17.1

Updated `environment/README.md` to make this the primary learner baseline.
Updated `environment/verify.sh` to report GCC and GDB as optional tools:
they are available for explicitly documented comparison/debugging exercises,
but GCC is not used to implement or build the lab's language tools. NASM
remains the implementation language for interpreters, compilers, and runtime
components.

GitHub Actions remains an independent Ubuntu 24.04 / NASM 2.16.01
compatibility check. New assembly should avoid unnecessary version-specific
features and be tested against both toolchains where practical.

## 2026-11-20 — G0 complete; G1 W1 specification committed

### G0 verification
- GitHub Actions run #22 passed on Ubuntu 24.04 with NASM 2.16.01.
- The full build assembled and linked all ten G0 programs.
- The full regression suite passed, including process lifecycle, memory byte
  order, array indexing, multi-buffer I/O, EOF, UINT64_MAX formatting,
  decimal parsing, invalid input, arithmetic overflow, overlong input, and
  empty EOF.
- The CI log ends with **All G0 checks passed.**
- The learner previously validated the original G0.01 batch in the Ubuntu VM.
- G0 is now considered complete as the machine-level foundation.

### G1 design completed
- Added `docs/G1_LANGUAGE_SPEC.md`, defining W1 (Word Language) version 0.1.
- W1 uses one unsigned 64-bit cell per variable and begins with a single
  `main()` block, `auto` declarations, assignment, arithmetic expressions,
  and `print`.
- Defined the grammar, identifier and literal rules, operator precedence,
  arithmetic semantics, variable model, limits, diagnostics, and exclusions.
- Chose a NASM lexer/parser that generates a direct-threaded instruction
  stream, executed by a NASM virtual machine.
- Each threaded instruction record is 16 bytes: an 8-byte NASM handler address
  and an 8-byte operand.
- This deliberately provides a modern teaching analogy to early B threaded
  execution, without claiming to reproduce its exact internal representation.
- Added three W1 source fixtures under `generations/G1/examples/`.
- Added `generations/G1/README.md`, clearly marking the examples as design
  fixtures and the interpreter as not yet implemented.
- Updated the architecture plan and recorded the W1 design decision.

### Next implementation
Implement the W1 interpreter in NASM in dependency order:
1. Bounded source input and lexical analysis.
2. Parser, declaration table, and variable resolution.
3. Expression parsing and direct-threaded instruction generation.
4. Threaded VM handlers and operand stack.
5. Decimal output, diagnostics, and positive/negative regression tests.
6. G1 CI build/test integration.

## 2026-11-20 — G0.05 validated; G0 foundation complete

- Added the decimal parser, boundary-focused lesson, and regression cases for
  0, 42, UINT64_MAX, UINT64_MAX + 1, invalid characters, overlong input,
  empty line, and EOF with zero bytes.
- The first test-harness insertion contained a shell quoting/line-splitting
  error. CI exposed it; the helper was corrected and the full suite then passed.
- GitHub Actions run #22 passed the complete suite, including all G0.05
  boundary cases. Its log ends with **All G0 checks passed.**

## 2026-11-20 — G0.04 validated by CI

- Added unsigned 64-bit integer-to-decimal conversion and its guided lesson.
- GitHub Actions run #8 passed on Ubuntu 24.04, including assembly/linking
  and the complete regression suite for that batch.

## 2026-11-20 — G0.02 and G0.03 validated by CI

- G0.02 added memory sections, load/store, little-endian byte order, and
  indexed byte-array access.
- G0.03 added repeated reads, EOF handling, EINTR retry, partial-write
  handling, and a write-all routine.
- GitHub Actions run #3 passed on Ubuntu 24.04, including environment
  verification, assembly/linking, and all G0.01–G0.03 regression checks.

## 2026-11-20 — G0.01 validated on learner Ubuntu VM

- Learner reported successful environment verification, assembly/linking of
  the initial five programs, and **All G0 checks passed**.
- This is validation on the learner's Ubuntu x86-64 Hyper-V VM.

## 2026-11-20 — Repository bootstrap

- Established the maintainer/learner contract: the maintainer creates and
  maintains all implementation artifacts; the learner follows the supplied
  labs without being asked to implement missing infrastructure.
- Selected Ubuntu x86-64, NASM, GNU ld, Bash, Git, and VS Code.
- Added the project charter, architecture, environment baseline, historical
  notes, G0 examples, build/test scripts, and guided lessons.
- Added GitHub Actions CI to install NASM and run environment verification,
  assembly/linking, and regression checks on pushes and pull requests.

### Current status

**G0 complete and CI-validated. G1 W1 v0.1 language specification and source
fixtures committed. G1 NASM interpreter implementation is the next task.**

