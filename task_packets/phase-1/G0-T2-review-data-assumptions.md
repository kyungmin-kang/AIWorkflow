# Plan Review Packet

- Task ID: `G0-T2`
- Review ID: `G0-T2`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-1`
- Title: `Review data assumptions before execution planning`
- Assigned Agent: `.agents/review/data_spec_reviewer.md`
- Assigned Skill: `.skills/data-spec-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `Spec Reviewer`
- Artifact Bundle: `data reality bundle`
- Component: `dataset_inventory.md + data_reality_check.md`
- Gate Stage: `spec_gate`
- Score Target: `8.5`
- Reviewed Versions: `dataset_inventory + data_reality_check current planning lock versions`

## Goal

`Challenge whether the data reality evidence is strong enough to support execution planning without hidden data surprises.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G0-T2`
- `ProjectDescription/dataset_inventory.md`
- `ProjectDescription/data_reality_check.md`
- `ProjectDescription/key_decisions.md`
- `.agents/review/data_spec_reviewer.md`
- `.skills/data-spec-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-data-decision>` — preserve locked source, freshness, and data-availability assumptions under review
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `ProjectDescription/backend_spec.md`

## Must Not Read

- prototype code
- production implementation code
- unrelated planning docs

## Inputs and Dependencies

- depends on `P0-T1`
- primary lock sources are the data inventory and data reality check

## Non-Goals

- creating new data analysis
- writing implementation code

## Review Checklist

- required data actually exists and is usable
- sampled-data assumptions are challenged explicitly
- update logic and access constraints are realistic
- hidden null, sparsity, and licensing risks are visible

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
