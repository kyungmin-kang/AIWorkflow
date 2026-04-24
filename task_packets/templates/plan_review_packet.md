# Plan Review Packet

- Task ID: `<TASK-ID>`
- Review ID: `<TASK-ID>`
- Step: `PLAN_REVIEW_GATE`
- Phase: `<phase-name>`
- Title: `<review-title>`
- Assigned Agent: `.agents/review/<agent-file>.md`
- Assigned Skill: `.skills/<skill-name>/SKILL.md`
- Log Target: `docs/review/pre_execution_review_log.md`
- Review Layer: `<Spec Reviewer | PM Reviewer | Drift Reviewer>`
- Artifact Bundle: `<product_functionality | data_reality | api_architecture | execution_plan>`
- Component: `<component-name>`
- Gate Stage: `<spec_gate | execution_plan_gate>`
- Score Target: `8.5`
- Reviewed Versions: `<doc@version, doc@version>`

Assigned agent must match `docs/governance/agent_routing_table.md`.

## Goal

`<single independent pre-execution review outcome>`

## Must Read

- `AGENTS.md`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_review_log.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md#<relevant-phase-or-task>`
- `<spec-path>#<relevant-section>`
- `<spec-path>#<relevant-section>`

## Decision Dependencies

- `KD-<id>` — `<decision entry reviewed by this gate>`
- `none` if no canonical decision entry applies directly

## May Read

- directly related planning progress entries
- directly related source or routing notes

## Must Not Read

- unrelated planning outputs
- unrelated implementation modules
- post-implementation review artifacts unless explicitly needed

## Related Scope

- Related step:
- Related task IDs:
- Gate dependency:

## Non-Goals

- implementing fixes directly in the review pass
- broadening the review beyond the packet scope

## Review Checklist

- structured score and breakdown
- active challenge of assumptions
- plain-language explanation
- explicit `If ignored, what breaks`
- blocker identification where applicable

## Output Format

- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` if gate state changes

## Review Log Instructions

Update `docs/review/pre_execution_review_log.md` with:

- review layer
- review type
- artifact bundle
- component
- reviewed versions
- decision IDs reviewed
- confidence
- score and breakdown
- verdict
- blocking issues
- top 3 issues
- high ROI fixes
- optional improvements
- why this matters
- if ignored, what breaks
- active challenge statement
- unresolved blockers

If the review changes gate readiness, also update `docs/review/pre_execution_gate.md`.
