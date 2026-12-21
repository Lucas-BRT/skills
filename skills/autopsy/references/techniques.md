# Debugging techniques for hard failures

Load this reference when a bug is a regression, intermittent, environment-dependent, or difficult to reproduce cleanly.

## Regression hunting (`git bisect`)

When a bug used to work on an earlier commit:

1. Verify that the known-good commit passes and the bad commit fails with the exact same command before bisecting.
2. Prefer automated bisect (`git bisect start <bad> <good>` followed by `git bisect run <script>`).
3. In the bisect script, return exit code `0` for good, `1` for bad, and `125` for unbuildable or irrelevant intermediate commits so git skips them safely.
4. Inspect the first bad commit diff to verify the actual mechanism rather than trusting the commit message alone.

## Minimizing complex reproductions

- Shrink the failing input by halving (binary search) until removing any remaining part makes the failure disappear.
- Freeze sources of nondeterminism: RNG seeds, clocks, locale, timezone, environment variables, and parallel worker counts.
- Strip unrelated configuration, plugins, or services until the failure triggers quickly and deterministically.

## Intermittent and concurrency bugs

- Run the failing test in a tight repeat loop (for example 50 to 200 iterations) or under CPU contention to surface timing windows reliably.
- Use language sanitizers and concurrency checkers where available (ThreadSanitizer, AddressSanitizer, race detectors, `Miri`, or deterministic task schedulers).
- Audit shared mutable state, lock ordering, check-then-act (TOCTOU) gaps, unawaited tasks, missing cancellation cleanup, and iteration over unordered collections.

## Environment and build-state mismatches

When a failure appears on one machine or CI runner but not another, diff systematically:

- Compiler, runtime, and dependency lockfile versions.
- OS, architecture, and libc (`glibc` vs. `musl`), path separators, case sensitivity, and file permissions.
- Inherited environment variables, working directory, stale build caches, or pre-existing daemon processes.

## When reproduction is impossible

If the environment or missing data blocks local reproduction:

1. Report the exact missing evidence preventing reproduction.
2. Propose the smallest non-invasive instrumentation or structured logging patch needed to capture the root cause on the next failure.
3. Wait for explicit user approval before modifying production code.
