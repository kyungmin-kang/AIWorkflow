# Plan Review Packet

- Task ID: `G0-T5`
- Review ID: `G0-T5`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-1`
- Title: `Review safety and legal risks before execution planning`
- Assigned Agent: `.agents/review/safety_spec_reviewer.md`
- Assigned Skill: `.skills/safety-spec-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `Spec Reviewer`
- Artifact Bundle: `safety bundle`
- Component: `planning safety and legal assumptions`
- Gate Stage: `spec_gate`
- Score Target: `8.5`
- Reviewed Versions: `current locked planning docs named in this packet`

## Goal

`Challenge whether the locked plan contains unresolved legal, privacy, secrets, or data-handling risks that should block execution planning.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G0-T5`
- `prototype_environment_rules.md`
- `ProjectDescription/dataset_inventory.md`
- `ProjectDescription/data_reality_check.md`
- `ProjectDescription/product_description.md`
- `ProjectDescription/key_decisions.md`
- `.agents/review/safety_spec_reviewer.md`
- `.skills/safety-spec-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-safety-decision>` — preserve locked legal, privacy, and sensitive-data handling assumptions under review
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`

## Must Not Read

- prototype code
- production implementation code
- unrelated planning docs

## Inputs and Dependencies

- depends on `P0-T1`
- primary lock sources are the safety-relevant planning docs named above

## Non-Goals

- writing implementation code
- deferring hard-stop risk into execution

## Review Checklist

- data licensing and copyright assumptions are explicit
- privacy and data-handling rules are realistic
- secrets and sensitive-data handling are not vague
- prototype shortcuts are not treated as safe defaults

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
