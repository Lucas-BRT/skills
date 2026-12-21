---
name: ferrum
description: Use when writing or reviewing Rust code, or when creating, auditing, or modifying Rust projects, `Cargo.toml`, `rust-toolchain.toml`, or Rust CI. Enforces idiomatic Rust design, `cargo nextest`, lints, and Cargo profiles.
---

# Ferrum

Apply these rules immediately to new Rust code. Load reference files only when the task touches their scope:

- Toolchain, workspace lints, `clippy.toml`, or Cargo profiles: read [references/lints-and-profiles.md](references/lints-and-profiles.md).
- `.config/nextest.toml` or Rust GitHub Actions CI: read [references/ci.md](references/ci.md).

## Verification

Pass `--locked` to every `cargo` command. Run tests with `cargo nextest`; use `cargo test` only for doctests (`--doc`) or another stated reason. Fix actionable warnings; when a lint exception is justified, use `#[expect(..., reason = "...")]` instead of `#[allow]` in the narrowest scope.

Before finishing, run:

- `cargo fmt --all -- --check`
- `cargo clippy --locked --workspace --all-targets -- -D warnings`
- `cargo nextest run --locked --workspace`

## Design and types

- Use the **newtype pattern** to wrap primitives, identifiers, and units so distinct concepts cannot be mixed up and invariants are validated once at construction (`TryFrom`, `FromStr`).
- Model domain values as structs and enums with `impl Type` methods and standard traits (`FromStr`, `Display`, `From`, `TryFrom`) instead of type aliases and loose free functions. Make invalid states unrepresentable.
- Introduce custom traits only when multiple types share an interface. Keep free functions only when no type owns the behavior.
- Accept borrowed types (`&str`, `&[T]`, `AsRef<Path>`) at function boundaries instead of requiring owned allocations. Fix ownership structure before reaching for `.clone()`.
- Keep visibility minimal: prefer private or `pub(crate)` items, and expose `pub` only for intentional API boundaries.

## Errors and tests

- Return `Result<T, E>` for recoverable errors, using typed error enums (`thiserror`) at library and domain boundaries. Propagate context with `?` and never swallow errors silently.
- Reserve `panic!`, `unwrap()`, and `expect()` for impossible invariants, and document the invariant in `expect("...")`.
- In tests, prefer returning `Result` or using descriptive `expect("...")` calls over bare `.unwrap()`.

## Constants and readability

- Replace magic literals (including in tests and fixtures) with documented `const NAME` declarations.
- Build error messages that mention limits with `format!` from the constant, and use `StatusCode::*` in HTTP tests.

## Async and runtime

Apply when building async services or concurrent workloads:

- Do not block the async executor with synchronous I/O, heavy CPU work (offload via `spawn_blocking`), or blocking locks across `.await`.
- Bound channels and task concurrency to apply backpressure.
- Use structured logging (`tracing`) instead of `println!` or `eprintln!` in services and libraries.

## Out of scope

Do not handle git or release workflows, GUI design, or container and deployment configuration.
