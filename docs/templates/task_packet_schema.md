# Task Packet Schema

Every task packet must include these sections:

- Task ID
- Step
- Phase
- Title
- Assigned Agent
- Assigned Skill
- Log Target
- Goal
- Must Read
- Decision Dependencies
- May Read
- Must Not Read
- Inputs and Dependencies
- Non-Goals
- step-specific instructions section

## Packet-Type Extensions

- Planning packets must include:
  - Evidence To Gather
  - Decision Outputs
  - Planning Log Instructions
  - Escalation Trigger
- Execution packets must include:
  - Pre-Coding Reasoning Checkpoint
  - Validation Plan
  - Baseline Validation Bundle
  - Progress Update Instructions
  - Return-to-Planning Trigger
- Review packets must include:
  - Related Scope
  - Review Checklist
  - Output Format
  - Review Log Instructions
- Plan-review packets must include:
  - Review Layer
  - Artifact Bundle
  - Component
  - Gate Stage
  - Score Target
  - Reviewed Versions
  - Review Checklist
  - Output Format
  - Review Log Instructions

## Routing Requirement

The `Assigned Agent` must match `docs/governance/agent_routing_table.md`.

If routing and packet ownership disagree:

- correct the packet first
- do not start work under the wrong agent

The `Step` must be one of:

- `PLANNING_PROOF`
- `PLAN_REVIEW_GATE`
- `PRODUCTION_EXECUTION`
- `REVIEW_DEPLOYMENT`

The `Log Target` must exist and must match the step log target defined in `docs/governance/harness_control.yaml`.

Do not omit any required section for the packet type in use.

For execution packets, the baseline validation bundle must cover:

- visible behavior matches expectation
- API contract unchanged
- no forbidden files touched
- no duplicate logic introduced
- no unnecessary recomputation introduced
