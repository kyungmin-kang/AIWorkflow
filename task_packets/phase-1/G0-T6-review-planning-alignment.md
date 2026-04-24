# Plan Review Packet

- Task ID: `G0-T6`
- Review ID: `G0-T6`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-1`
- Title: `Review planning alignment from a PM perspective`
- Assigned Agent: `.agents/review/pm_reviewer.md`
- Assigned Skill: `.skills/pm-planning-alignment-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `PM Reviewer`
- Artifact Bundle: `planning alignment bundle`
- Component: `locked planning set`
- Gate Stage: `spec_gate`
- Score Target: `8.5`
- Reviewed Versions: `current locked planning docs named in this packet`

## Goal

`Challenge whether the locked planning set still matches product intent, preserves flows, controls scope, and respects non-goals.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G0-T6`
- `ProjectDescription/product_description.md`
- `ProjectDescription/frontend_spec.md`
- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`
- `ProjectDescription/key_decisions.md`
- `.agents/review/pm_reviewer.md`
- `.skills/pm-planning-alignment-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-product-scope-decision>` — preserve locked product-intent, scope, and non-goal decisions under review
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `ProjectDescription/one_page_brief.md`

## Must Not Read

- prototype code
- production implementation code
- unrelated planning docs

## Inputs and Dependencies

- depends on `P0-T1`
- primary lock sources are the locked planning docs above

## Non-Goals

- redesigning the product
- writing implementation code

## Review Checklist

- plan still matches product intent
- scope is controlled
- non-goals are preserved
- hidden execution complexity is not being deferred

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
