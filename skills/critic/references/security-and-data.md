# Security, data integrity, and concurrency audit checklist

Use this reference when reviewing code that handles authentication, untrusted inputs, secrets, databases, migrations, network boundaries, or concurrent state.

## Trust boundaries and input handling

- Validate and bound size, length, count, and depth of every untrusted input (HTTP bodies, query params, files, IPC, environment) before parsing or allocating.
- Check injection surfaces: shell execution, SQL queries, HTML/template rendering, regex catastrophic backtracking, path traversal (`../` and symlink escapes), SSRF, and unsafe deserialization.
- Confirm error handling at boundaries fails closed rather than bypassing checks on parse or lookup errors.

## Authentication and authorization

- Verify both **authentication** (valid identity) and **object-level authorization** (permitted on the exact target resource) on every route, RPC, or command.
- Check token expiration, signature validation, scope checks, and constant-time comparison for secrets.
- Verify privileged actions cannot be triggered via unintended fallbacks or default-allow rules.

## Secrets and sensitive data

- Flag hardcoded credentials, tokens passed in CLI arguments (visible in process lists), overly permissive credential files (require owner-only permissions such as `0600`), and secrets or PII written to logs, error messages, or crash reports.

## Data integrity and migrations

- Check multi-step writes for atomicity and transaction boundaries; trace what happens on crash or failure halfway through.
- Audit schema migrations for safe execution against existing production rows (defaults, nullability, locks, backward compatibility, and rollback or expand-and-contract safety).
- Verify destructive operations require explicit guards and cannot silently truncate or overwrite live data.

## Concurrency and idempotency

- Check duplicate deliveries, retried requests, and webhook/job replays for idempotency.
- Look for check-then-act (TOCTOU) races, inconsistent lock ordering, blocking calls inside async executors, and unbounded queues, spawns, or retries without backpressure.
