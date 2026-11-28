# Technical and Pedagogical Decisions

## D-001 — Maintainer builds; learner consumes

**Date:** 2026-11-20

**Decision:** ChatGPT is responsible for creating and maintaining the lab's
implementations, scripts, documentation, tests, and progress records. The user
is the end user of the lab and is not expected to implement its compiler or
runtime infrastructure.

**Reason:** This is the explicit learning arrangement requested by the user.

## D-002 — Ubuntu x86-64 hosted execution

**Date:** 2026-11-20

**Decision:** Use the user's existing Ubuntu VM under Hyper-V as the primary
environment, targeting Linux x86-64 ELF executables.

**Reason:** It provides a stable native environment for NASM and Linux system
calls without diverting the project into bootloader or operating-system work.

## D-003 — Visual Studio Code

**Date:** 2026-11-20

**Decision:** Use Visual Studio Code as the recommended editor.

**Reason:** The editor is not the learning objective; there is no pedagogical
reason to require Vim.

## D-004 — NASM implementation constraint

**Date:** 2026-11-20

**Decision:** Interpreters, compilers, and runtime components developed for
the lab are to be implemented in NASM assembly. Bash may orchestrate builds
and tests. NASM and GNU ld are allowed foundational tools.

**Reason:** This preserves the user's premise that no existing high-level
language/compiler is available. The distinction between assembler, linker,
loader, and language compiler will be taught explicitly.

## D-005 — W1 begins as a word-oriented threaded language

**Date:** 2026-11-20

**Decision:** The first lab language is W1 (Word Language), specified in
docs/G1_LANGUAGE_SPEC.md. It uses unsigned 64-bit cells, a single
main() block, auto declarations, assignment, arithmetic expressions,
and a print built-in. Its NASM interpreter will parse source into a
direct-threaded instruction stream and execute it in a NASM virtual machine.

**Reason:** This provides a complete but deliberately narrow language while
making the word-oriented data model and threaded execution strategy tangible.
It is a modern teaching analogy to early B, not a reconstruction of B's
original source, syntax, or exact threaded-code representation.

**Consequences:** Character data, pointers, arrays, control flow, and
user-defined functions are deferred. The W1 specification is normative for
the first interpreter implementation; any changes must be recorded.

## D-006 — Preserve G1; evolve control flow and functions in G2

**Date:** 2026-11-28

**Decision:** G1 W1 v0.1 is a completed, validated baseline and will remain
independently buildable and testable. G2 will extend the word-oriented model
rather than retroactively changing G1. The planned G2 sequence begins with
comparisons, conditional branches, if/else, and while, followed by
user-defined functions, parameters, return values, and a call stack. Exact
syntax and semantics remain subject to a dedicated G2 specification before
implementation.

**Reason:** Control flow introduces the need for branch instructions and
conditions; functions add a separate call/return discipline and activation
state. Separating these steps keeps each new mechanism observable and testable.

**Consequences:** G1 source, interpreter, tests, and lesson remain stable.
G2 will have its own implementation, build/test scripts, CI coverage, and
learner lessons. No G2 learner action is required until that vertical slice
is complete and validated.

## D-007 — Separate NASM foundation course before G2

**Date:** 2026-11-28

**Decision:** Create a supporting NASM and x86-64 course under
courses/nasm-x86-64/, separate from generations/ and generation-specific
lessons. The course will progress from NASM source fundamentals through
registers, memory addressing, flags/branches, stack/procedures, Linux
system calls, the System V AMD64 ABI, and guided reading of the G1 interpreter.

**Reason:** G0 and G1 were successfully built and run, but running the
programs did not establish that the learner could comfortably read the
assembly implementation. A focused course closes that gap without assuming
prior NASM fluency or diverting into unrelated architecture topics.

**Consequences:** G1 remains frozen. G2 design/implementation is paused until
the course has covered the concepts needed to follow the interpreter.
The maintainer supplies all runnable examples, build/test scripts, and
walkthroughs; the learner is not assigned implementation work.
