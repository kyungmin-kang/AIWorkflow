# Plan Review Packet

- Task ID: `G1-T2`
- Review ID: `G1-T2`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-3`
- Title: `Review execution-plan drift risk before production execution`
- Assigned Agent: `.agents/review/drift_reviewer.md`
- Assigned Skill: `.skills/execution-plan-drift-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `Drift Reviewer`
- Artifact Bundle: `execution-plan bundle`
- Component: `implementation_plan.md + task packets`
- Gate Stage: `execution_plan_gate`
- Score Target: `8.5`
- Reviewed Versions: `implementation_plan current version + named task packet versions + locked planning docs`

## Goal

`Challenge whether the execution plan or packets still require reinterpretation, ambiguous contracts, or hidden architecture thinking during implementation.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G1-T2`
- `docs/execution/implementation_plan.md`
- `ProjectDescription/product_description.md`
- `ProjectDescription/frontend_spec.md`
- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`
- `ProjectDescription/key_decisions.md`
- `task_packets/phase-0/P0-T1-confirm-planning-lock-and-execution-inputs.md`
- `task_packets/phase-1/G0-T1-review-architecture-and-api-contracts.md`
- `task_packets/phase-1/G0-T2-review-data-assumptions.md`
- `task_packets/phase-1/G0-T3-review-ux-functionality-and-product-flow.md`
- `task_packets/phase-1/G0-T4-review-efficiency-risks.md`
- `task_packets/phase-1/G0-T5-review-safety-and-legal-risks.md`
- `task_packets/phase-1/G0-T6-review-planning-alignment.md`
- `.agents/review/drift_reviewer.md`
- `.skills/execution-plan-drift-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-drift-risk-decision>` — preserve locked planning and execution-constraint decisions that drift review must verify
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `docs/planning/planning_lock_checklist.md`

## Must Not Read

- prototype code
- production implementation code
- unrelated planning docs

## Inputs and Dependencies

- depends on `P1-T1`
- primary execution-planning sources are `implementation_plan.md`, the task packets, and the locked planning docs

## Non-Goals

- rewriting the architecture
- writing implementation code

## Review Checklist

- tasks do not require fresh architecture thinking
- packet `Needs` are bounded and sufficient
- contracts are clear enough for constrained execution
- production execution can start without reopening planning

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
