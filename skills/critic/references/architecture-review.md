# Architecture and plan review checklist

Use this reference when auditing design documents, RFCs, or implementation plans before code is written.

## Problem fit and simplicity

- Verify the design solves the stated problem and actual bottleneck rather than engineering for hypothetical scale or unrelated requirements.
- Challenge unnecessary abstractions, extra services, new dependencies, or duplicate frameworks when existing primitives already fit.
- Check whether the simplest reversible change was considered and rejected for a real, stated reason.

## Irreversible decisions (one-way doors)

Scrutinize hard-to-reverse choices first:

- Persistent data schemas, file formats, and storage layouts.
- Public APIs, CLI flags, configuration schemas, and wire protocols.
- Security trust boundaries, tenancy isolation, and credential handling.
- Flag missing versioning, compatibility, or migration paths for any one-way door.

## State ownership and failure modes

- Identify the single source of truth for every piece of state; flag duplicated state that can drift silently.
- Trace failure paths end to end: dependency timeouts, partial writes, network partitions, restarts mid-task, disk full, and quota limits.
- Check blast radius: confirm a failure in one component degrades gracefully rather than cascading globally.
- Verify timeouts, bounded queues, backpressure, and cancellation behavior are specified explicitly.

## Verification and rollout readiness

- Confirm the plan defines concrete acceptance criteria, test strategy, and failure checks before coding starts.
- Check rollout and rollback safety: how will the change be validated locally or in staging, and how do we recover if production regresses?
- Flag unstated assumptions or unverified external claims that should be checked against primary sources before committing to the design.
