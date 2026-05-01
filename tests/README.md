# tests/

Test suites. Empty at v0.1 — directory skeleton in place.

## Organisation

- `unit/` — fast, isolated, no external dependencies. Schema validation, fold logic, hash chain integrity, optimiser-on-fixtures.
- `integration/` — touches a real database, real executors, real network. SQL Server in Docker is acceptable; CI requires it.

## Mandatory test classes (when prototype lands)

- **Schema validation** — every event type has positive and negative test cases.
- **Merkle chain integrity** — appending events out of order, with wrong predecessor hashes, with tampered payloads — all must fail validation.
- **Fold determinism** — same event log, same fold, same final state. Bit-for-bit.
- **Replay consistency** — `materialised_state` rebuilt from event log matches incremental updates produced by CDC.
- **Optimiser determinism** — same inputs, same constraints, same output (within solver tolerances). Reproducibility is a transparency requirement.
- **Hallucinatory drift detection** — deliberately corrupt the materialised state, verify the recompute-and-compare job catches it.
