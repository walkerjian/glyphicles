# Event Schemas

JSON Schemas for the 12 event types defined in the v0.1 manifest, plus the common envelope.

## Files in this directory

- `_envelope.schema.json` — the envelope every event carries.
- `plan_created.schema.json`, `glyphicle_added.schema.json` — the two events stubbed out for v0.1.

## To be added (v0.1 completion)

- `plan_baselined`, `plan_closed`
- `glyphicle_started`, `glyphicle_completed`, `glyphicle_replanned`
- `resource_pool_declared`, `resource_state_observed`
- `lap_started`, `lap_completed`
- `herd_member_event`

Each is a one- to two-screen JSON Schema constraining the payload field of the envelope. Add them when adding the corresponding handler in `src/glyphicles/events/`.

## Validation

Every event is validated twice on append:
1. Against `_envelope.schema.json` for envelope conformance.
2. Against the type-specific schema for payload conformance.

Validation failure means the event is rejected, not stored. There is no place for invalid events to accumulate.

## Versioning

Event schemas are versioned per file via the `$id` URL. Old events remain replayable; new event types add new schemas; semantic changes to existing event types require a new version under a new `$id`.
