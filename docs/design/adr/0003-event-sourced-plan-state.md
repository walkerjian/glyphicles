# ADR-0003: Event-sourced plan state, not mutable plan documents

## Status

Accepted, 2026-05-01.

## Context

Glyphicles plans must be mutable during execution (the "plan-as-you-go" requirement for agentic workflows where steps are generated and revised at runtime), auditable (every mutation traceable to its origin), reversible (any prior coherent state recoverable), and protected against *hallucinatory drift* — the failure mode where the plan as stored diverges from the actual history of work.

Two architectural options:

1. **Mutable plan document.** Plan is a row or document that gets edited in place; history is a separate change-log table updated by triggers or application code.
2. **Event-sourced plan.** Plan state is derived as a fold over an append-only validated event log; the log is the source of truth, not a side-effect of edits to a primary document.

## Decision

Event-sourced. The plan is the fold over the validated event log; there is no mutable plan document as a primary artefact.

A `materialised_state` cache exists for query performance but is rebuildable from the event log at any time, and is verifiable against it via periodic recomputation.

## Consequences

**Wins:**
- Atomicity (events append atomically), durability (the log is journalled), auditability (every mutation has timestamp, author, causal predecessor), reversibility (replay to any point in time), reproducibility (same log, same state).
- Hallucinatory drift is prevented by construction: there is no place for inconsistent state to accumulate, because the canonical state is the fold and any unauthorised mutation is automatically discarded.
- Time-travel queries are first-class. "What did the plan look like at 14:32?" is `fold(events where timestamp ≤ '14:32')`.
- Concurrent mutations from agents, optimisers, and humans are coordinated through optimistic concurrency on causal predecessor references rather than coarse locking.
- The optimiser writing replanning events with attached rationale satisfies the transparency requirement structurally.

**Costs:**
- Higher up-front design effort: the event types and their validation logic must be designed carefully.
- Schema migrations on event types are harder than column migrations; once an event type is in production, changing its semantics requires versioning rather than mutation.
- Replay performance for very long histories requires snapshot infrastructure. (Deferred to v0.2; not a v0.1 concern.)
- Developers unfamiliar with event sourcing have a learning curve.

**Mitigations:**
- Event types are added incrementally as use cases demand them, not pre-emptively.
- Every event type has a JSON Schema in `schema/events/` for validation.
- The `materialised_state` table presents a familiar relational view for ad-hoc queries; developers don't need to fold events for every read.

## References

- Greg Young's CQRS/Event Sourcing work.
- Rich Hickey's Datomic (immutable database, time as first-class).
- Snodgrass et al. on temporal databases (1990s) — the formal distinction between transaction time and valid time.
- Glyphicles manifest v0.1, "Event Schema" section.
