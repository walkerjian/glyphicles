# Glyphicles

> Closed-loop Gantt-native orchestration with transparent optimisation. Plan, observe, and adapt herds of work — agents, bots, HPC jobs, lab automation, build pipelines — through a single legible substrate.

**Status:** v0.1 — design crystallised, scaffold in place, prototype not yet started.

**Author:** Joseph Ian Walker (walkerjian)
**Originated:** 2026-05-01, Rockhampton, Queensland, Australia
**Chronicles of Q anchor:** COQ-2026-05-01-GLYPHICLES-MANIFEST-V0.1

---

## What is a glyphicle?

A glyphicle is an atomic unit of work with declared temporal extent, declared dependencies, declared resource demands, and a reference to whatever actually executes it (a shell command, an MCP call, an HTTP request, a function, a human task). Glyphicles compose into plans. Plans run, lap, accrue distributions of behaviour, and are observed through a Gantt-native dashboard with herd rollups and transparent optimiser rationale.

Etymology: *glyph* (unit of inscribed meaning) + *-cles* (Greek heroic suffix, from *kleos* / renown). Each glyphicle is a small named labourer whose deeds accrue into a chronicle.

## Why does this exist?

Existing agent orchestration tools descend from a node-graph tradition that treats topology as primary and time as derived. HPC-lineage tools treat execution as primary and treat planning surfaces as afterthoughts. Neither provides a planning-and-observation surface where time, resources, costs, dependencies, and live execution state are co-legible — and neither provides transparent optimisation under explicit constraints.

The MSProject paradigm — resource pools with capacity and cost rates, tasks with durations and dependencies, baselines for drift comparison, dual Gantt and PERT views — has been the right shape for forty years. Its absence from the agent-era stack is conspicuous. Glyphicles ports the paradigm forward, replaces *plan-then-execute* with *plan-as-event-log-with-laps*, and keeps the optimisation transparent.

## Read the manifest

The full design rationale lives in [`docs/manifest/glyphicles-manifest-v0.1.html`](docs/manifest/glyphicles-manifest-v0.1.html). Open it in a browser. Everything else in this repository is downstream of that document.

## Repository layout

```
glyphicles/
├── README.md                          # this file
├── LICENSE-FRAMEWORK                  # to be selected (candidate: Hadal Commons)
├── LICENSE-IMPLEMENTATION             # to be selected (candidate: Apache 2.0 or MIT)
├── CHANGELOG.md
├── CONTRIBUTING.md
├── .gitignore
├── .editorconfig
│
├── docs/
│   ├── manifest/                      # the section-0 manifest, canonical design doc
│   ├── design/                        # supporting design notes, ADRs, diagrams
│   └── coq/                           # Chronicles of Q entries for this project
│
├── schema/
│   ├── events/                        # JSON Schema for each event type
│   ├── sql-server/                    # SQL Server DDL (temporal tables, Service Broker)
│   ├── postgres/                      # PostgreSQL DDL (portability target)
│   └── ontology/                      # JSON-LD contexts for PROV-O, OTel, CIM bridges
│
├── src/
│   ├── glyphicles/
│   │   ├── core/                      # plan, glyphicle, resource models; fold logic
│   │   ├── events/                    # event envelope, validation, hashing, append
│   │   ├── executors/                 # substrate adapters (shell, http, mcp, ...)
│   │   ├── optimiser/                 # LP, MPC, queueing, bandits
│   │   └── observers/                 # CDC consumers, dashboard feeds
│   └── dashboard/                     # Gantt-native UI
│
├── tests/
│   ├── unit/
│   └── integration/
│
├── examples/
│   ├── hello-glyphicle/               # smallest possible working plan
│   └── lapping-herd/                  # herd of glyphicles across multiple laps
│
└── scripts/                           # dev tooling, schema generators, etc.
```

## Getting started (when prototype lands)

The first prototype targets SQL Server Developer Edition (free for development; corporates license as they grow). PostgreSQL is the portability target and will follow shortly after.

For now there is nothing to run. The scaffold is a placeholder and the manifest is the artefact.

## Open questions

See [`docs/design/open-questions-v0.2.md`](docs/design/open-questions-v0.2.md).

## License

To be determined. The conceptual framework is a candidate for the Hadal Commons License (consistent with the broader liber-lobidoris work). The reference implementation will likely be Apache 2.0 or MIT. Both files are placeholders until the decision is made.

---

*Glyphicles is one projection of a brachistodynamic holonomic flow over a parsimonious manifold. The conserved motion across projects manifests here as the unification of temporal planning, resource accounting, and cryptographically-anchored provenance into a single legible substrate.*
