---
name: safety-spec-review
description: Run a hard pre-execution review of legal, privacy, data-handling, and secrets-risk assumptions during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked plan is safe enough to proceed.
---

# Safety Spec Review

## Purpose

Run a hard pre-execution review of legal, privacy, data-handling, and secrets-risk assumptions during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked plan is safe enough to proceed.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. `prototype_environment_rules.md`
5. locked planning docs named by the packet

If any input is missing, stop and write:

```text
SAFETY_SPEC_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
SAFETY_SPEC_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Components reviewed:
Main legal risks expected:
Main privacy or secrets risks expected:
Main prototype leakage risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `prototype_environment_rules.md`
- locked planning docs named by the packet

### May Read

- `ProjectDescription/backend_spec.md` when storage or secrets flow matters
- `ProjectDescription/backend_api_design_spec.md` when exposure or third-party integration matters

### Must Not Read

- prototype code
- production implementation code
- unrelated task packets
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
SAFETY_SPEC_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review data, legal, privacy, secrets, and security assumptions in the locked plan
- treat undocumented safety decisions as blockers or conditional failures
- do not convert hard-stop risks into optional notes

### Safety Challenge

- challenge licensing or copyright assumptions for free and commercial use
- challenge whether data handling in planning already violates the prototype environment rules
- challenge whether secrets or PII handling is vague enough to create execution-time improvisation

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
SAFETY_SPEC_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
SAFETY_SPEC_REVIEW_COMPLETION_REPORT
Skill: safety-spec-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Safety Spec Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `SAFETY_SPEC_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Spec Reviewer
Artifact bundle: data reality bundle
Component: dataset_inventory.md
Score: 8.7 / 10
Breakdown:
- correctness: 9.0
- completeness: 8.5
- clarity: 8.5
- efficiency awareness: 8.0
- risk visibility: 9.5
Verdict: PASS
Critical issues (blocking):
- none
Top 3 issues:
- Add one clearer note about commercial-use restrictions.
- Confirm the exact retention boundary for sampled data.
- Add one explicit runtime-secrets note for future execution tasks.
High ROI fixes:
- Copy the licensing constraint summary into key decisions.
Optional improvements:
- Add a direct quote snippet reference from the dataset license page.
Why this matters (non-technical explanation):
- The team needs to know early if the product idea is allowed and safe to operate.
If ignored, what breaks:
- Execution could build against a dataset or handling pattern that creates legal or security problems later.
Active challenge statement:
- No blocking issues found after active challenge.
```

## Edge Cases

- the plan is legal for prototype use but not commercial use
- the data source is safe but secrets-handling assumptions are vague
- a risk is already an accepted locked risk rather than a new blocker

## Stop Conditions

- stop and write `SAFETY_SPEC_REVIEW_BLOCKER` if the docs are too incomplete to score safely
- stop and write `SAFETY_SPEC_REVIEW_BLOCKER` if continuing would require inventing legal, privacy, or secrets assumptions

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
