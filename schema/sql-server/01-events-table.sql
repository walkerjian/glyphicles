-- =============================================================================
-- Glyphicles — SQL Server DDL — events table
-- =============================================================================
-- Initial substrate: SQL Server 2016+ (system-versioned temporal tables).
-- Run against a fresh database; this is v0.1 schema, not migration-aware yet.
-- =============================================================================

-- Schema for clean separation
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'glyph')
    EXEC('CREATE SCHEMA glyph');
GO

-- =============================================================================
-- Events table — the source of truth.
-- =============================================================================
-- This is a system-versioned (temporal) table. Every UPDATE/DELETE is captured
-- in glyph.events_history automatically with SysStartTime / SysEndTime.
--
-- In normal operation events are INSERT-only; the temporal versioning protects
-- against operational mishaps (manual edits, migration errors, corruption).
-- =============================================================================

CREATE TABLE glyph.events (
    event_id        CHAR(26)        NOT NULL,    -- ULID
    event_type      VARCHAR(64)     NOT NULL,
    predecessor_id  CHAR(26)        NULL,        -- ULID, null for first event in plan
    plan_id         CHAR(26)        NOT NULL,    -- ULID
    actor           VARCHAR(256)    NOT NULL,
    actor_class     VARCHAR(16)     NOT NULL,    -- human|optimiser|agent|system
    timestamp_aest  DATETIME2(3)    NOT NULL,    -- AEST primary, per author preference
    timestamp_utc   DATETIME2(3)    NOT NULL,    -- UTC alongside for portability
    payload         NVARCHAR(MAX)   NOT NULL,    -- JSON, validated at app layer
    rationale       NVARCHAR(MAX)   NULL,        -- JSON, required when actor_class='optimiser'
    hash            CHAR(64)        NOT NULL,    -- SHA-256, hex-encoded
    SysStartTime    DATETIME2       GENERATED ALWAYS AS ROW START NOT NULL,
    SysEndTime      DATETIME2       GENERATED ALWAYS AS ROW END   NOT NULL,
    PERIOD FOR SYSTEM_TIME (SysStartTime, SysEndTime),
    CONSTRAINT pk_events PRIMARY KEY (event_id),
    CONSTRAINT ck_events_actor_class CHECK (actor_class IN ('human','optimiser','agent','system')),
    CONSTRAINT ck_events_payload_json CHECK (ISJSON(payload) = 1),
    CONSTRAINT ck_events_rationale_json CHECK (rationale IS NULL OR ISJSON(rationale) = 1)
)
WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE = glyph.events_history));
GO

-- =============================================================================
-- Indexes
-- =============================================================================
-- (plan_id, timestamp_utc) — the most common query: "give me this plan's history"
CREATE INDEX ix_events_plan_time
    ON glyph.events (plan_id, timestamp_utc);

-- (event_type) — filter by type for cluster-specific queries
CREATE INDEX ix_events_type
    ON glyph.events (event_type);

-- (predecessor_id) — chain walking
CREATE INDEX ix_events_predecessor
    ON glyph.events (predecessor_id)
    WHERE predecessor_id IS NOT NULL;

-- (actor_class, timestamp_utc) — useful for "show me all optimiser events"
CREATE INDEX ix_events_actor_time
    ON glyph.events (actor_class, timestamp_utc);
GO

-- =============================================================================
-- Notes
-- =============================================================================
-- The hash column is computed at the application layer over a canonicalised
-- representation of (event_id, event_type, predecessor_id, plan_id, actor,
-- actor_class, timestamp_utc, payload, rationale). The Merkle chain is
-- verified by re-hashing in order of (plan_id, timestamp_utc).
--
-- Service Broker setup, materialised_state table, and CDC configuration are
-- in separate scripts. This file establishes the event log itself.
GO
