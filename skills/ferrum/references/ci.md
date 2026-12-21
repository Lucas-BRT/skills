# Rust CI and Nextest configuration

## Version and SHA resolution rule

Before writing any workflow file, resolve the current release tag and full commit SHA for every third-party GitHub Action and pinned CLI tool (such as `cargo-nextest`). Never leave `<COMMIT_SHA>`, `<TAG>`, or `<NEXTEST_VERSION>` unresolved, and never guess a commit SHA from memory.

## Audit mode (existing repositories)

Inspect `.config/nextest.toml` and `.github/workflows/*.yml` first. Report gaps prioritized by impact and wait for user approval before modifying CI workflows.

## Nextest profile (`.config/nextest.toml`)

Define a CI profile so the suite reports every failure instead of stopping at the first one:

```toml
[profile.ci]
fail-fast = false
```

## GitHub Actions CI (`.github/workflows/ci.yml`)

Use [ci.yml](ci.yml) as the canonical workflow template when creating or rewriting Rust CI.

Key rules:
- Keep one workspace-wide job for `fmt`, `clippy`, and `nextest` rather than one job per crate.
- Do not use `cancel-in-progress: true` on release workflows.
- `dtolnay/rust-toolchain` reads `rust-toolchain.toml` automatically when present.
- Pass `--locked` to every `cargo` command so lockfile drift fails CI immediately.
- Use a single `shared-key` across Rust jobs in the same workspace.
- Include `cargo test --doc --locked --workspace` only when doctests exist.

## Library-only CI gates

Add these gates only for published library crates or crates with non-trivial feature flags (skip them for internal apps and plain binaries):

- **Feature combinations (`cargo-hack`):** install `cargo-hack@<VERSION>` via pinned `taiki-e/install-action` and run `cargo hack check --locked --feature-powerset --workspace --exclude-private`.
- **Public API compatibility (`cargo-semver-checks`):** run pinned `obi1kenobi/cargo-semver-checks-action@<COMMIT_SHA> # <TAG>` on published library crates.
