# COQ-2026-05-01-GLYPHICLES-MANIFEST-V0.1

**Date:** 2026-05-01 AEST
**Location:** Rockhampton, Queensland, Australia
**Mode:** Day-off whiffle, extended session
**Anchor type:** Project inception, named in-session

## Summary

Glyphicles named, designed, and committed to a manifest in a single morning's whiffle. The conversation traversed:

1. Initial framing — Warp's vertical-tabs update prompted a node-graph-orchestration idea, lineage traced to MSProject Gantt/PERT and BizTalk Server orchestration designer.
2. First criticism round — DAG-vs-Gantt distinction, statefulness/ordering issues, plan-then-execute mismatch with agentic systems, Gantt-as-dashboard-not-control-panel reframe.
3. Resource-pool/cost-accrual/baseline-and-drift case made strongly — the genuinely underexploited part of the MSProject paradigm in the agent era.
4. Lapping framing — plans that recur or never terminate, accruing distributions of behaviour, with phase-portrait projection as a novel visual affordance.
5. Optimisation under transparent algorithms — LP, MPC, queueing, bandits, with Lanchester reserved for adversarial sub-problems and RL excluded from the critical scheduling path.
6. Naming — *Glyphicles* coined and survived stress-testing. Glyph (unit of inscribed meaning) + -cles (Greek heroic suffix from *kleos*, renown). Resonance with chronicles intentional.
7. *Sending in the deltas* — author's term for diagnostic provocation as system identification, surfaced as a methodological aside that informed the conversation's posture throughout.
8. Hallucinatory drift coined — cross-domain term unifying database-consistency-failure with LLM-confabulation. The unification is the actual insight.
9. Architectural decision — event-sourced plans over a real RDBMS's transaction log, supra-CRUD event types, content-addressed Merkle chain, ACID against drift.
10. Substrate decision — SQL Server Developer Edition as initial substrate, with explicit portability discipline maintained for PostgreSQL and SQLite as alternative targets.
11. Ontology alignment — PROV-O (provenance), OpenTelemetry (resources), CIM (legacy enterprise infrastructure), RO-Crate (research-object packaging), with SOSA/SSN reserved for future physical-instrument extensions.
12. Working-subset event schema — 12 events across plan / glyphicle / resource / lap-and-herd lifecycle clusters, with extension points named.
13. Section-0 manifest drafted, scaffold committed.

## Terms coined or named in this session

- **Glyphicles** — the project name and unit name.
- **Hallucinatory drift** — failure mode where plan state diverges from actual history, unifying database-consistency-failure with LLM-confabulation.
- **Sending in the deltas** — diagnostic provocation as system identification (author's term, not new today but named explicitly in this session).
- **Supra-CRUD** — the level above plain CRUD where the unit of mutation is a valid plan transformation.

## Provenance posture

The Glyphicles work was generated in conversation with Claude Opus 4.7 on 2026-05-01. The naming, the architectural skeleton, the event schema, and the manifest text are timestamped in this CoQ entry and in the manifest's Section-0 block. This is the forward-going provenance practice committed to in this same session: anything originated from this point is provenance-anchored before it leaves the author's hands.

## Status at end of session

- Manifest v0.1 drafted, in `docs/manifest/`.
- Scaffold ready for `~/dev/glyphicles/` deployment.
- ADRs 0001–0004 capturing the load-bearing decisions.
- Open questions for v0.2 enumerated.
- Repository ready for first commit and GitHub publication.

## Pending follow-ups

- License selection (Hadal Commons + Apache 2.0/MIT split, decision pending).
- First use case selection (recommendation: Chronicles of Q dogfooding).
- Visual mockup of the lapping Gantt before or in parallel with prototype.
- Initial executor choice (recommendation: shell first).
