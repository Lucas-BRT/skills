# Toolchain, workspace lints, and Cargo profiles

## Audit mode (existing repositories)

In an existing repository, inspect `rust-toolchain.toml`, `Cargo.toml`, member manifests, and `clippy.toml` before editing. Report deviations prioritized by impact and wait for user approval before changing toolchain, lints, or profiles. Enforce rules in configuration files rather than prose.

## Toolchain (`rust-toolchain.toml`)

Resolve the target Rust release version before writing; never leave `<RUST_VERSION>` or floating `stable` in a project file.

```toml
[toolchain]
channel = "<RUST_VERSION>"
profile = "minimal"
components = ["rustfmt", "clippy"]
```

Declare the matching Minimum Supported Rust Version (`rust-version = "<MSRV>"`) in `[workspace.package]` (or `[package]`). Clippy reads `rust-version` automatically, so do not duplicate `msrv` in `clippy.toml`.

## Version pinning

- Pin exact versions for everything that affects builds or CI: `rust-toolchain.toml`, `Cargo.lock` (`--locked`), third-party CI actions (full commit SHA with version tag comment), and installed CLI tools (`--version <VERSION> --locked`). Never use `stable`, `latest`, or floating major tags in build configuration.
- Keep pinned versions synchronized whenever the same version appears in multiple files (`rust-toolchain.toml`, `Cargo.toml`, and CI workflows).
- Make dependency or toolchain bumps intentionally in dedicated changes, and run `cargo audit` (or `cargo deny check advisories`) when auditing dependencies for security advisories.

## Workspace lints (`Cargo.toml`)

Define lints once in the root `Cargo.toml`:

```toml
[workspace.lints.rust]
unsafe_code = "deny" # or "forbid" when unsafe is never needed
unreachable_pub = "warn"
missing_debug_implementations = "warn"

[workspace.lints.rustdoc]
broken_intra_doc_links = "deny"

[workspace.lints.clippy]
pedantic = { level = "warn", priority = -1 }
nursery = { level = "warn", priority = -1 }
cargo = { level = "warn", priority = -1 }

# Async and runtime safety
await_holding_lock = "deny"

# Selected restriction lints (never enable the full restriction group)
undocumented_unsafe_blocks = "warn"
unwrap_used = "warn"
expect_used = "warn"
todo = "warn"
unimplemented = "warn"
dbg_macro = "warn"
print_stdout = "warn" # omit for CLIs that write to stdout
print_stderr = "warn" # omit for CLIs that write to stderr
```

Inherit in every member crate `Cargo.toml`:

```toml
[lints]
workspace = true
```

## Clippy thresholds (`clippy.toml`)

Keep behavioral thresholds in a root `clippy.toml`:

```toml
cognitive-complexity-threshold = 30
allow-unwrap-in-tests = true
allow-expect-in-tests = true
```

## Known lint exceptions and gotchas

- **`nursery` false positives:** suppress individual false hits locally with `#[expect(clippy::..., reason = "...")]` instead of disabling the group.
- **`cargo::multiple_crate_versions`:** override to `allow` in `[workspace.lints.clippy]` only when transitive dependencies make it unactionable.
- **CLIs:** omit `print_stdout` and `print_stderr` when stdout/stderr output is part of the user interface.
- **Single-crate repositories:** use `[lints.rust]`, `[lints.rustdoc]`, and `[lints.clippy]` directly instead of `[workspace.lints]`.
- **Suppressions:** always prefer `#[expect(..., reason = "...")]` over `#[allow]` in the narrowest scope so stale suppressions fail automatically.

## Cargo profiles (`Cargo.toml`)

```toml
[profile.dev]
debug = 0 # or "line-tables-only"

[profile.dev.package."*"]
debug = false

[profile.release]
strip = true
# Add when release build time matters:
# lto = "thin"
# codegen-units = 16
```

Raise `opt-level` in `[profile.dev]` or `[profile.dev.package."*"]` only when local dev runs are visibly slow.
