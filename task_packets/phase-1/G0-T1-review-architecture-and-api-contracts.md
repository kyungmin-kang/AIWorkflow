# Plan Review Packet

- Task ID: `G0-T1`
- Review ID: `G0-T1`
- Step: `PLAN_REVIEW_GATE`
- Phase: `phase-1`
- Title: `Review architecture and API contracts before execution planning`
- Assigned Agent: `.agents/review/architecture_api_spec_reviewer.md`
- Assigned Skill: `.skills/architecture-api-spec-review/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `Spec Reviewer`
- Artifact Bundle: `API/architecture bundle`
- Component: `backend_spec.md + backend_api_design_spec.md`
- Gate Stage: `spec_gate`
- Score Target: `8.5`
- Reviewed Versions: `backend_spec lock metadata + backend_api_design_spec lock metadata`

## Goal

`Challenge whether the backend and API planning artifacts are execution-ready without hidden redesign during implementation.`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#G0-T1`
- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`
- `ProjectDescription/key_decisions.md`
- `.agents/review/architecture_api_spec_reviewer.md`
- `.skills/architecture-api-spec-review/SKILL.md`
- `docs/review/pre_execution_review_log.md`

## Decision Dependencies

- `none`

## Decision Dependencies

- `KD-<relevant-architecture-contract-decision>` — preserve locked API, service-boundary, and storage assumptions under review
- `none` only if `ProjectDescription/key_decisions.md` has no active entry constraining this slice

## May Read

- `ProjectDescription/product_description.md`

## Must Not Read

- prototype code
- production implementation code
- unrelated planning docs

## Inputs and Dependencies

- depends on `P0-T1`
- primary lock sources are the backend and API specs

## Non-Goals

- redesigning the API
- writing implementation code

## Review Checklist

- API can actually serve the intended UI behavior
- response shapes and error states are specified
- storage and service boundaries are clear
- hidden scale and over-fetching risks are visible

## Output Format

- use the exact `REVIEW OUTPUT` structure from `docs/review/review_gate_rules.md`

## Review Log Instructions

- append the structured result to `docs/review/pre_execution_review_log.md`
- update `docs/review/pre_execution_gate.md` if blocker state changes
- record decision IDs reviewed and confidence
