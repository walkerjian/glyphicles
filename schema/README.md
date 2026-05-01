# Schema

This directory holds:
- `events/` — JSON Schemas for every event type, language-agnostic.
- `sql-server/` — DDL scripts for the SQL Server reference substrate.
- `postgres/` — DDL scripts for the PostgreSQL portability target (stub at v0.1).
- `ontology/` — JSON-LD contexts for PROV-O, OpenTelemetry, CIM, RO-Crate bridges (stub at v0.1).

## Status at v0.1

- `events/` — envelope schema and two example payload schemas (`plan_created`, `glyphicle_added`). The remaining ten event types listed in the manifest are to be added during prototype work.
- `sql-server/` — events table with system-versioned temporal versioning and the core indexes. Service Broker setup, `materialised_state` table, and CDC configuration are pending.
- `postgres/` — empty at v0.1. Will mirror the SQL Server DDL using the `temporal_tables` extension and JSONB.
- `ontology/` — empty at v0.1. Will hold JSON-LD context files mapping Glyphicles concepts to PROV-O, OpenTelemetry semantic conventions, CIM classes, and RO-Crate metadata vocabulary.
