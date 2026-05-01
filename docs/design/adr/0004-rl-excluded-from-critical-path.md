# ADR-0004: Reinforcement learning excluded from critical scheduling path

## Status

Accepted, 2026-05-01.

## Context

The current trajectory in agent orchestration tooling pulls toward RL-based or learned schedulers. RL can produce policies that outperform hand-coded heuristics on raw metrics. However, the policy is opaque: when the scheduler reroutes work, the reasoning is encoded in network weights, not as inspectable structure.

Glyphicles' core differentiator is *transparency of optimisation*. The dashboard is also an explanation surface: every optimiser-driven plan mutation must be queryable for "why did this happen," with the answer structurally present rather than reconstructed after the fact.

## Decision

Reinforcement learning is **excluded from the critical scheduling path**. Scheduling decisions come from transparent optimisers:

- Linear / mixed-integer programming for resource allocation under capacity constraints.
- Model-predictive control for closed-loop replanning over a receding horizon.
- Queueing theory for capacity sizing under stochastic durations.
- Multi-armed and contextual bandits for model-selection / endpoint-routing under uncertainty (these are interpretable enough to retain).
- Lanchester equations reserved for adversarial sub-problems.

RL retains a permitted role in *learning the cost and duration distributions* that feed the optimisers above. The distributions are inspectable; the scheduling decisions remain transparent.

## Consequences

- The optimiser's rationale is structurally available: LP duals expose constraint shadow prices, MPC exposes cost-function evaluations, queueing models expose closed-form derivations.
- Glyphicles will likely underperform RL-based schedulers on raw throughput metrics in some scenarios. This is an accepted trade-off.
- The auditability story is dramatically stronger, which matters for any deployment where decisions must be explainable.
- Contributors who want to add ML-driven scheduling will need to either fit it into the distribution-learning role or argue for a revisit of this ADR.

## Notes

This ADR is the algorithmic-content analogue of ADR-0003's structural commitment to event-sourced provenance. Both are saying: the system's reasoning must be inspectable, by construction, not by promise.
