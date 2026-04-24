# Review Task Packet

Use this packet only for `REVIEW_DEPLOYMENT`, which is the independent post-implementation review step.

Pre-execution gate reviews must use `task_packets/templates/plan_review_packet.md`.

- Task ID: `<TASK-ID>`
- Review ID: `<TASK-ID>`
- Step: `REVIEW_DEPLOYMENT`
- Phase: `<phase-name>`
- Title: `<review-title>`
- Assigned Agent: `.agents/review/<agent-file>.md`
- Assigned Skill: `.skills/<skill-name>/SKILL.md`
- Log Target: `docs/review/review_log.md`

Assigned agent must match `docs/governance/agent_routing_table.md`.

## Goal

`<single independent review outcome>`

## Related Scope

- Related step:
- Related task IDs:
- Release candidate:

## Must Read

- `AGENTS.md`
- `environment_and_execution_rules.md`
- `docs/execution/implementation_plan.md#<relevant-phase-or-task>`
- `docs/execution/implementation_progress.md#<relevant-entry-or-range>`
- `docs/review/review_log.md#<relevant-entry-or-range>`
- `docs/review/release_gate.md#<relevant-entry-or-range>`
- `<spec-path>#<relevant-section>`
- `<implementation-path or test-path>`

## Decision Dependencies

- `KD-<id>` — `<decision entry being checked during review>`
- `none` if no canonical decision entry applies directly

## May Read

- directly related tests
- directly related schemas or API contracts

## Must Not Read

- unrelated planning docs
- unrelated modules
- prototype code unless the review explicitly audits non-reuse

## Non-Goals

- implementing fixes directly in the review pass
- broadening the review beyond the packet scope

## Review Checklist

- alignment with locked plan
- visible behavior
- API contract consistency
- data assumptions
- code quality
- security/secrets handling
- deployment readiness

## Output Format

- findings ordered by severity
- evidence
- recommended fix or disposition

## Review Log Instructions

Update `docs/review/review_log.md` with:

- status
- review type
- related step and phase
- related task IDs
- release candidate
- decision IDs reviewed
- confidence
- files reviewed
- findings summary
- evidence
- release gate impact
- follow-up tasks or blocker if any

If the review affects ship readiness, also update `docs/review/release_gate.md`.
