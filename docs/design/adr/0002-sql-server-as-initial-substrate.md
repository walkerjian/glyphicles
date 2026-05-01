# ADR-0002: SQL Server Developer Edition as initial substrate

## Status

Accepted, 2026-05-01.

## Context

Glyphicles requires a substrate with industrial-strength ACID guarantees, a journalled write-ahead log, time-travel query support, and built-in change-data-capture for event distribution. Building these primitives is out of scope; we adopt an existing RDBMS.

Candidates considered: SQL Server, PostgreSQL, SQLite, custom event-log-on-filesystem.

## Decision

Initial substrate is Microsoft SQL Server Developer Edition.

Reasoning:

- **System-versioned (temporal) tables since SQL Server 2016** provide "what did the plan look like at time T" natively, with no extension or hand-rolling required.
- **Service Broker** provides asynchronous message-based event distribution with persistence and ordering guarantees.
- **Change Data Capture** produces event streams from table mutations natively.
- **Column-store indexes** suit the analytical workload of accrued distributions across thousands of laps.
- **Developer Edition is free** for development and learning; corporate users license as they scale. This makes the tool approachable for individuals and viable as a commercial product.
- **The author has deep operational familiarity with SQL Server** from Project Server / Exchange / SharePoint / BizTalk integration work, dramatically lowering the ergonomic cost.
- **Windows-native deployment on `psyjak`** integrates cleanly with WMI for OS-level resource observability (CIM tree).

## Consequences

- Glyphicles inherits a battle-tested durable substrate and avoids reinventing storage primitives.
- Schema is designed to be ACID-database-agnostic; SQL Server-specific features (temporal tables, Service Broker) are isolated behind interfaces.
- PostgreSQL is the explicit portability target for v0.3+ (WAL, logical replication, JSONB, LISTEN/NOTIFY, TimescaleDB, temporal_tables extension).
- SQLite is the single-user portability target for laptop-scale or embedded use.
- Mac-native development on `psymin` requires SQL Server in Docker; this is acceptable for development.
- License cost matters at corporate scale but does not affect individuals or developers, which is the right gradient.

## Notes for revisit

If the open-source distribution path becomes the priority over individual-developer ergonomics, this decision should be revisited. PostgreSQL would become the reference and SQL Server would move to the "supported alternative" tier.
