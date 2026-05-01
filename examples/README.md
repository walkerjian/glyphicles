# examples/

Worked examples. Empty at v0.1 — directory skeleton in place.

## Planned examples

### `hello-glyphicle/`

The smallest possible working plan. One glyphicle that runs `echo "hello"` via the shell executor. Demonstrates: plan creation, glyphicle addition, execution, event-log inspection. Probably 30 lines of code total once the core lands.

### `lapping-herd/`

A herd of N glyphicles running in parallel, repeated across M laps, with accruing per-lap statistics and herd-rollup visualisation. Demonstrates: herd_member_event wrapping, lapping semantics, distribution accrual, dashboard rollup affordances. The canonical demo for the Glyphicles paradigm.

## Future examples

- A small bot scraping job — the realistic agent-orchestration use case.
- A lab-automation analogue — sample changes, pump-down cycles, measurements, scheduled in MSProject style with Glyphicles' adaptive replanning.
- Chronicles of Q dogfooding — manual glyphicle entries representing intellectual work units, with optimiser surfacing patterns in the author's workflow.
