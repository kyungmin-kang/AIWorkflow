---
name: data-spec-review
description: Run a hard pre-execution review of the data reality artifacts during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the documented data assumptions are strong enough for execution planning.
---

# Data Spec Review

## Purpose

Run a hard pre-execution review of the data reality artifacts during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the documented data assumptions are strong enough for execution planning.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. locked `ProjectDescription/dataset_inventory.md`
5. locked `ProjectDescription/data_reality_check.md`

If any input is missing, stop and write:

```text
DATA_SPEC_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
DATA_SPEC_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Component:
Datasets reviewed:
Main missing-data risks expected:
Main prototype leakage risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `ProjectDescription/dataset_inventory.md`
- `ProjectDescription/data_reality_check.md`

### May Read

- `ProjectDescription/key_decisions.md` when a data blocker was already locked
- `ProjectDescription/backend_spec.md` when downstream assumptions depend on field shape

### Must Not Read

- prototype code
- production implementation code
- unrelated task packets
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
DATA_SPEC_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review whether the documented data actually exists, is usable, and can support the product
- review whether sample evidence is representative enough for planning
- treat undocumented access, licensing, or update behavior as risk visibility failures

### Prototype Leakage Checks

- challenge assumptions that latest-sample behavior equals historic behavior
- challenge null-rate, sparsity, and unusable-column risks
- challenge claims that sampled performance or cleanliness will scale automatically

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
DATA_SPEC_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
DATA_SPEC_REVIEW_COMPLETION_REPORT
Skill: data-spec-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Data Spec Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `DATA_SPEC_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Spec Reviewer
Artifact bundle: data reality bundle
Component: data_reality_check.md
Score: 8.6 / 10
Breakdown:
- correctness: 9.0
- completeness: 8.0
- clarity: 8.5
- efficiency awareness: 8.5
- risk visibility: 9.0
Verdict: PASS
Critical issues (blocking):
- none
Top 3 issues:
- Historic null-rate monitoring should be added to execution planning.
- Update-check logic needs one clearer source field.
- Licensing notes should quote the authoritative source section.
High ROI fixes:
- Add one execution task for incremental null-rate validation on full-scale pulls.
Optional improvements:
- Add one sample row example for the most critical table.
Why this matters (non-technical explanation):
- The team needs confidence that the data in planning is real enough to build against.
If ignored, what breaks:
- Execution may discover too late that key columns are mostly empty or update differently than expected.
Active challenge statement:
- No blocking issues found after active challenge.
```

## Edge Cases

- the column exists but is mostly missing and therefore functionally unusable
- the sample is clean but licensing or access assumptions are still weak
- the data reality check is strong for the prototype but weak for incremental updates

## Stop Conditions

- stop and write `DATA_SPEC_REVIEW_BLOCKER` if the data evidence is too incomplete to score safely
- stop and write `DATA_SPEC_REVIEW_BLOCKER` if continuing would require guessing whether the data is usable

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
