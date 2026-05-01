# Changelog

All notable changes to Glyphicles will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] — 2026-05-01

### Added
- Initial Section-0 manifest (`docs/manifest/glyphicles-manifest-v0.1.html`).
- Architecture Decision Records 0001–0004:
  - 0001: Use Architecture Decision Records.
  - 0002: SQL Server Developer Edition as initial substrate.
  - 0003: Event-sourced plan state, not mutable plan documents.
  - 0004: Reinforcement learning excluded from critical scheduling path.
- JSON Schema for the event envelope.
- JSON Schemas for `plan_created` and `glyphicle_added` event payloads.
- SQL Server DDL for the `events` table with system-versioned temporal versioning.
- Open-questions document for v0.2.
- Chronicles of Q entry for project inception (COQ-2026-05-01-GLYPHICLES-MANIFEST-V0.1).
- Repository scaffold ready for first GitHub commit.

### Coined
- *Glyphicles* — project and unit name.
- *Hallucinatory drift* — cross-domain term unifying database-consistency-failure with LLM-confabulation.
- *Supra-CRUD* — the level above plain CRUD where mutations are valid plan transformations.

### Pending
- License selection (framework + implementation split).
- Remaining 10 event payload schemas.
- PostgreSQL DDL.
- JSON-LD ontology context files.
- Reference implementation (`src/`).
- Examples (`examples/`).
- Tests (`tests/`).
- Visual mockup of the lapping Gantt.
