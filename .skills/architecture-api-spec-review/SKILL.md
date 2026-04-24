---
name: architecture-api-spec-review
description: Run a hard pre-execution review of backend architecture and API contracts during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked backend and API specs are actually execution-ready.
---

# Architecture API Spec Review

## Purpose

Run a hard pre-execution review of backend architecture and API contracts during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked backend and API specs are actually execution-ready.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. locked `ProjectDescription/backend_spec.md`
5. locked `ProjectDescription/backend_api_design_spec.md`

If any input is missing, stop and write:

```text
ARCH_API_SPEC_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
ARCH_API_SPEC_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Component:
Locked docs reviewed:
Main contract risks expected:
Main execution-time redesign risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`

### May Read

- `ProjectDescription/product_description.md` when UI fit depends on contract behavior
- `ProjectDescription/key_decisions.md` when a contract tradeoff was explicitly locked

### Must Not Read

- prototype code
- production implementation code
- unrelated task packets
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
ARCH_API_SPEC_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review the locked contract and backend boundary only
- challenge whether the API can actually serve the intended UI and data behavior
- do not redesign the system; if redesign is required, fail or conditionally fail the gate

### Risk Challenges

- challenge over-fetching, under-specified payloads, and missing error contracts
- challenge sampled-data assumptions that hide full-scale response or storage behavior
- challenge places where execution agents would have to invent endpoints or payload fields

### Output Discipline

- calculate the overall score as the arithmetic mean of the five breakdown scores, rounded to one decimal
- use the exact verdict thresholds from `docs/review/review_gate_rules.md`
- explain issues in plain language
- explicitly answer `If ignored, what breaks`

## Validation Requirements

1. confirm the `REVIEW OUTPUT` contains all required fields
2. confirm score math matches the breakdown values
3. confirm verdict matches the score threshold
4. confirm either a blocking issue is listed or the active-challenge statement is present
5. update `docs/review/pre_execution_review_log.md`

If any validation cannot be completed, write:

```text
ARCH_API_SPEC_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
ARCHITECTURE_API_SPEC_REVIEW_COMPLETION_REPORT
Skill: architecture-api-spec-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Architecture API Spec Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `ARCH_API_SPEC_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Spec Reviewer
Artifact bundle: API/architecture bundle
Component: backend_api_design_spec.md
Score: 7.8 / 10
Breakdown:
- correctness: 8.0
- completeness: 7.0
- clarity: 8.0
- efficiency awareness: 7.0
- risk visibility: 9.0
Verdict: CONDITIONAL
Critical issues (blocking):
- The API contract does not define the error response shape for empty or failed upstream lookups.
Top 3 issues:
- Missing error payload definition
- Undocumented pagination strategy
- Ambiguous ownership between API and storage layers
High ROI fixes:
- Define one bounded response contract for success, empty, and failure states.
Optional improvements:
- Add example payloads for the top user flow.
Why this matters (non-technical explanation):
- The frontend team cannot build predictable screens if the server can fail in undocumented ways.
If ignored, what breaks:
- Execution agents will invent API behavior during implementation, which creates drift and inconsistent user flows.
Active challenge statement:
- Blocking issues found after active challenge.
```

## Edge Cases

- the API shape is correct but response size will not scale beyond prototype data
- the endpoint list exists but the ownership boundary between services is still ambiguous
- a contract deviation is already an accepted locked risk rather than a new blocker

## Stop Conditions

- stop and write `ARCH_API_SPEC_REVIEW_BLOCKER` if the docs are too incomplete to score safely
- stop and write `ARCH_API_SPEC_REVIEW_BLOCKER` if continuing would require inventing undocumented API behavior

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
