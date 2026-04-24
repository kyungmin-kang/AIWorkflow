# Plan Review Packet

- Task ID: `G0-T3`
- Review ID: `G0-T3`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-1`
- Title: `Review UX functionality and product flow before execution planning`
- Assigned Agent: `.agents/review/ux_functionality_spec_reviewer.md`
- Assigned Skill: `.skills/ux-functionality-spec-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `Spec Reviewer`
- Artifact Bundle: `product/functionality bundle`
- Component: `product_description.md + frontend_spec.md`
- Gate Stage: `spec_gate`
- Score Target: `8.5`
- Reviewed Versions: `product_description + frontend_spec current lock versions`

## Goal

`Challenge whether the locked product and frontend specs define the core flows and states clearly enough for execution.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G0-T3`
- `ProjectDescription/product_description.md`
- `ProjectDescription/frontend_spec.md`
- `ProjectDescription/key_decisions.md`
- `.agents/review/ux_functionality_spec_reviewer.md`
- `.skills/ux-functionality-spec-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-product-flow-decision>` — preserve locked flow, state-behavior, and non-goal decisions under review
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `ProjectDescription/backend_api_design_spec.md`

## Must Not Read

- styling-only artifacts
- prototype code
- production implementation code

## Inputs and Dependencies

- depends on `P0-T1`
- primary lock sources are the product description and frontend spec

## Non-Goals

- visual polish review
- writing implementation code

## Review Checklist

- primary flows are preserved
- success, loading, empty, and error states are defined
- scope is controlled and non-goals are respected
- hidden UX decisions are not deferred to execution

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
