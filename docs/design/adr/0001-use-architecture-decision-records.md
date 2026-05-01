# ADR-0001: Use Architecture Decision Records

## Status

Accepted, 2026-05-01.

## Context

Glyphicles will accumulate design decisions over time, and the rationale for each decision matters as much as the decision itself. Without a record, decisions get re-litigated, the reasoning is lost, and "why is it this way" becomes archaeology rather than reference.

## Decision

Use Architecture Decision Records (ADRs) per Michael Nygard's lightweight format. Each ADR is a short Markdown document numbered sequentially in `docs/design/adr/`, with sections: Status, Context, Decision, Consequences. Older ADRs that are superseded remain in place; they are marked superseded with a pointer to the replacement.

## Consequences

- Decisions become part of the documented design rather than tribal knowledge.
- The history of design evolution is auditable, which fits the broader project posture of provenance-anchored work.
- Light overhead per decision; no tooling required beyond plain Markdown.
- Aligns with the Glyphicles event-log philosophy applied to its own design: every decision is an appended record, never a rewrite.
