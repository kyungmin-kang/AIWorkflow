---
name: ux-functionality-spec-review
description: Run a hard pre-execution review of product flow and frontend functionality during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked UX behavior is clear enough for execution without reinterpretation.
---

# UX Functionality Spec Review

## Purpose

Run a hard pre-execution review of product flow and frontend functionality during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked UX behavior is clear enough for execution without reinterpretation.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. locked `ProjectDescription/product_description.md`
5. locked `ProjectDescription/frontend_spec.md`

If any input is missing, stop and write:

```text
UX_FUNCTIONALITY_SPEC_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
UX_FUNCTIONALITY_SPEC_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Component:
Primary user flows reviewed:
Main missing-state risks expected:
Main execution-time interpretation risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `ProjectDescription/product_description.md`
- `ProjectDescription/frontend_spec.md`

### May Read

- `ProjectDescription/backend_api_design_spec.md` when flow viability depends on contract shape
- `ProjectDescription/key_decisions.md` when a scope tradeoff is already locked

### Must Not Read

- styling-only artifacts
- prototype code
- production implementation code
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
UX_FUNCTIONALITY_SPEC_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review functionality, flow, and user-visible state coverage
- do not spend the review on styling polish
- treat missing loading, empty, error, or success states as completeness failures

### Product Challenge

- challenge whether scope is controlled and non-goals are respected
- challenge whether the API and data assumptions can support the proposed flow
- challenge hidden UX decisions being deferred to execution

### Output Discipline

- calculate score from the five required dimensions
- use the exact verdict thresholds from `docs/review/review_gate_rules.md`
- explain why the issue matters in plain language
- explicitly answer `If ignored, what breaks`

## Validation Requirements

1. confirm the `REVIEW OUTPUT` contains all required fields
2. confirm score math matches the breakdown values
3. confirm verdict matches the score threshold
4. confirm at least one blocking issue or the active-challenge statement is present
5. update `docs/review/pre_execution_review_log.md`

If any validation cannot be completed, write:

```text
UX_FUNCTIONALITY_SPEC_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
UX_FUNCTIONALITY_SPEC_REVIEW_COMPLETION_REPORT
Skill: ux-functionality-spec-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `UX Functionality Spec Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `UX_FUNCTIONALITY_SPEC_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Spec Reviewer
Artifact bundle: product/functionality bundle
Component: frontend_spec.md
Score: 6.9 / 10
Breakdown:
- correctness: 7.0
- completeness: 6.0
- clarity: 7.0
- efficiency awareness: 7.0
- risk visibility: 7.5
Verdict: FAIL
Critical issues (blocking):
- The user flow defines the happy path but not the empty or error states for the primary page.
Top 3 issues:
- Missing empty state
- Missing error recovery path
- Filter behavior is ambiguous
High ROI fixes:
- Define the visible states and one fallback interaction for the primary flow.
Optional improvements:
- Add one example interaction sequence.
Why this matters (non-technical explanation):
- The build team cannot ship a reliable page if they do not know what the screen does when the data is missing or fails.
If ignored, what breaks:
- Execution agents will invent visible behavior during implementation and the shipped flow will drift from the intended product.
Active challenge statement:
- Blocking issues found after active challenge.
```

## Edge Cases

- success states are documented but failure states are missing
- the flow is valid but scope creep is hidden in optional language
- the product description and frontend spec disagree on one key interaction

## Stop Conditions

- stop and write `UX_FUNCTIONALITY_SPEC_REVIEW_BLOCKER` if the flow definition is too incomplete to score safely
- stop and write `UX_FUNCTIONALITY_SPEC_REVIEW_BLOCKER` if continuing would require inventing missing UX behavior

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
