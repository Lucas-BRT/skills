---
name: autopsy
description: Use when investigating bugs, test failures, regressions, crashes, or unexpected behavior. Enforces strict reproduction before any code edit, single-hypothesis isolation, proven root cause, and regression testing.
---

# Autopsy

Find and prove the root cause before changing production code. Never patch symptoms by trial and error.

For regression hunting (`git bisect`), intermittent or concurrency bugs, environment mismatches, or minimizing complex reproductions, also read [references/techniques.md](references/techniques.md).

## Hard gate: reproduce before editing

**Do not edit production code until a failing command or automated test reproduces the bug.**

If reproduction is genuinely impossible (for example, missing hardware or an unlogged production-only fault), stop, state the exact blocker, and ask the user before applying any speculative patch or diagnostic instrumentation.

## Investigation loop

1. **Capture the exact symptom:** read the full error message, stack trace, exit status, and failing inputs verbatim. Do not paraphrase away details.
2. **Build a minimal reproduction:** write the smallest automated test or deterministic command that fails for the reported reason.
3. **Test one hypothesis at a time:** state one concrete cause, predict what evidence confirms or refutes it, and inspect real state, logs, or code. Discard refuted hypotheses cleanly; never stack unrelated speculative edits.
4. **Pause after two failed hypotheses:** if two hypotheses fail to explain the symptom, stop guessing and check external assumptions against primary documentation or deeper diagnostics.
5. **Prove root cause, then fix minimally:** point to the exact mechanism (file and line) that causes the failure. Apply the smallest fix that eliminates the cause, not a downstream workaround.
6. **Verify and lock in regression coverage:** re-run the original reproduction to confirm it passes, run the relevant test suite, keep the regression test, and remove any temporary debug logging.

## Required report

Summarize concisely: exact symptom, reproduction command or test, proven root cause with `path:line` evidence, minimal fix applied, and verification results.

## Out of scope

Do not refactor unrelated code while fixing a bug, and do not add broad new features inside a bug-fix investigation.
