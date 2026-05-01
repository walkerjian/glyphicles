# Contributing

Glyphicles is at v0.1 and not yet ready for external contributions. The architecture skeleton exists; the prototype does not.

When the project opens for contribution, the following will apply.

## Design before code

Significant changes are documented as Architecture Decision Records in `docs/design/adr/` *before* the corresponding code is written. The ADR captures context, decision, and consequences. ADRs are appended, not edited; superseded ADRs remain in place with a pointer to the replacement.

This mirrors Glyphicles' own architectural commitment: append-only history, never rewrite.

## Provenance posture

Every contribution is provenance-anchored. Commit messages reference the ADR or CoQ entry that motivates them where applicable. The CoQ corpus in `docs/coq/` is the project's chronicle and is part of the design substrate, not optional documentation.

## Code style

To be specified once the language choice is committed (ADR-0005, pending).

## Tests

Mandatory for any code touching:
- Event validation
- Hash chain integrity
- Fold logic
- Optimiser determinism

Optional but encouraged for everything else.

## What's in scope, what isn't

In scope: planning, observation, transparent optimisation, ontology bridges, dashboard surfaces.

Out of scope: building a workflow execution engine. Glyphicles delegates execution to existing runtimes and is deliberately not competing with Temporal, Airflow, Slurm, etc.

Potential future scope, currently deferred: distributed multi-node deployment, multi-tenant SaaS hosting, alternative dashboard front-ends, language bindings beyond the reference language.

## Code of conduct

Disagreements on technical matters are welcomed. Disagreements that personalise differences are not. Critical pushback on ideas is the design culture; criticism of people is not.
