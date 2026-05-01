# Open Questions for v0.2

These are decisions deferred from the v0.1 manifest. They block nothing in scaffolding terms, but each one shapes the prototype.

## 1. License selection

- **Framework license:** Hadal Commons (consistent with `liber-lobidoris`) is the working candidate. Decision pending.
- **Implementation license:** Apache 2.0 or MIT for the reference code. Apache 2.0 is more defensive (patent grant, attribution survives forks); MIT is lighter. Apache 2.0 is the default unless argued otherwise.

## 2. Visual mockup before or after working prototype

The Gantt-with-laps visual is the differentiator. Recommendation: produce a minimal SVG mockup of the lapping Gantt in parallel with the schema-and-event-log prototype, so the data model bends toward a chosen visual rather than the other way round. Even a paper sketch counts.

## 3. Initial executor coverage

Three obvious candidates for the first executor:
- **Shell command** — broadest applicability, cleanest semantics, smallest surface.
- **HTTP** — covers most external API integrations.
- **MCP call** — directly relevant for agent orchestration.

Recommendation: ship shell first (it's the universal substrate), HTTP second, MCP third.

## 4. First use case

Candidates:
- A small bot herd doing repeated work (web scraping, data collection).
- A lab-automation analogue from the high-vacuum surface physics background (sample changes, pump-down cycles, measurements, recipe scheduling).
- The author's own intellectual workflow — Chronicles of Q as a manually-maintained glyphicle stream, made first-class.

The third option folds the tool back onto its creator's workflow and gives the tightest dogfooding loop. Recommendation: lean toward Chronicles-of-Q dogfooding for v0.2.

## 5. Optimiser implementation

LP/MIP solver candidates:
- **HiGHS** — open-source, modern, fast. Recommended default.
- **CBC** — open-source, mature, slower than HiGHS.
- **Gurobi** — commercial, fastest, free academic license.

Recommendation: HiGHS for the reference implementation, with a clean solver-abstraction interface so Gurobi can be swapped in for high-throughput scenarios.

## 6. Hallucinatory drift detection beyond ACID

ACID prevents the obvious failure mode (partial writes, lost mutations, race conditions). Higher-order drift detectors worth considering:
- Periodic recomputation of materialised state from full event-log replay, hash-comparison against current materialised state, alarm on mismatch.
- Periodic verification of the Merkle chain integrity on the event log itself.
- Distributional anomaly detection on glyphicle outcomes — if a glyphicle class's accrued distribution suddenly shifts mode, flag it.

Recommendation: build the first two as scheduled jobs; the third is a v0.3 concern.

## 7. Dashboard technology

Open question. Candidates:
- Web app (React + D3 or similar) — most accessible.
- Native (electron + similar) — better integration with local OS state.
- Terminal UI (textual, ratatui) — fits the "atom of construction is a terminal command" early framing.

Recommendation: web app for the reference dashboard, with a JSON HTTP API that anyone can build alternative front-ends against. Terminal UI is a future contribution.

## 8. Repository structure for the multi-machine context

Glyphicles will likely run across `psyjak`, `psymin`, and `psyclo`. Open question: does the canonical SQL Server instance live on `psyjak` (Windows, SQL Server native) or in Docker on `psymin` (Mac, fewer GUI distractions, the orchestration node anyway)?

Recommendation: SQL Server on `psyjak` for native Windows performance and the Service Broker / WMI integration; `psymin` runs the dashboard and optimiser as clients.
