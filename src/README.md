# src/

Reference implementation. Empty at v0.1 — only the directory skeleton is in place. Language and runtime are not yet committed; ADR-0005 (pending) will record the choice.

## Module organisation

- `glyphicles/core/` — domain model: plan, glyphicle, resource, lap, herd. The fold logic that derives plan state from the event log lives here.
- `glyphicles/events/` — event envelope, validation, hashing, append API. Reads JSON Schemas from `schema/events/`.
- `glyphicles/executors/` — substrate adapters. One submodule per executor kind (shell, http, mcp, function, human). Each adapter exposes the same interface: take a glyphicle's `substrate_ref`, run it, append `glyphicle_started` and `glyphicle_completed` events.
- `glyphicles/optimiser/` — LP, MPC, queueing, bandits implementations. Each writes `glyphicle_replanned` events with rationale attached when it makes a decision.
- `glyphicles/observers/` — CDC consumers, dashboard feed generators, alerting hooks. Read-side only; never appends events.
- `dashboard/` — the Gantt-native UI. Likely a separate sub-package or even a separate language (web app) that talks to the rest of the system through a JSON HTTP API.

## Language / runtime candidates (open)

- **Python** — strongest ML/optimisation library ecosystem (HiGHS, scipy, networkx, pulp), good ergonomics, ubiquitous.
- **TypeScript / Node** — excellent for the dashboard half; less natural for the optimiser.
- **Polyglot** — Python for the core/events/executors/optimiser, TypeScript for the dashboard, with a JSON HTTP API between them.

Recommendation tentatively: polyglot, with Python being the language used for `glyphicles/` proper and TypeScript for `dashboard/`. To be confirmed in ADR-0005.
