---
name: efficiency-spec-review
description: Run a hard pre-execution review of efficiency, scale, and compute risk during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked plan hides expensive work or prototype-only assumptions.
---

# Efficiency Spec Review

## Purpose

Run a hard pre-execution review of efficiency, scale, and compute risk during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked plan hides expensive work or prototype-only assumptions.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. locked planning docs named by the packet for data, backend, API, and decisions

If any input is missing, stop and write:

```text
EFFICIENCY_SPEC_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
EFFICIENCY_SPEC_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Components reviewed:
Main cost risks expected:
Main scale risks expected:
Main prototype-only assumptions expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- locked planning docs named by the packet

### May Read

- `ProjectDescription/product_description.md` when a user flow drives cost or latency
- `ProjectDescription/frontend_spec.md` when the UI shape affects request fanout

### Must Not Read

- prototype code
- production implementation code
- unrelated task packets
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
EFFICIENCY_SPEC_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review plan-level efficiency and scale risk only
- treat full recomputation, over-fetching, and hidden heavy-compute assumptions as primary concerns
- do not drift into code-level optimization advice

### Scale Challenge

- challenge whether the plan scales beyond prototype data size and happy paths
- challenge whether expensive ETL or storage assumptions are hidden in vague language
- challenge whether incremental vs rebuild behavior is actually defined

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
EFFICIENCY_SPEC_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
EFFICIENCY_SPEC_REVIEW_COMPLETION_REPORT
Skill: efficiency-spec-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Efficiency Spec Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `EFFICIENCY_SPEC_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Spec Reviewer
Artifact bundle: API/architecture bundle
Component: backend_spec.md
Score: 8.1 / 10
Breakdown:
- correctness: 8.5
- completeness: 8.0
- clarity: 8.0
- efficiency awareness: 7.5
- risk visibility: 8.5
Verdict: CONDITIONAL
Critical issues (blocking):
- The plan does not define incremental update behavior for the largest dataset.
Top 3 issues:
- Missing incremental path
- Potential full recomputation on every refresh
- Unbounded API payload for summary views
High ROI fixes:
- Define the incremental update contract and bound the summary payload now.
Optional improvements:
- Add one estimated full-scale cost note to key decisions.
Why this matters (non-technical explanation):
- The build may work on small samples but become slow and expensive when the real dataset arrives.
If ignored, what breaks:
- Execution can produce a technically correct system that is too slow or costly to operate.
Active challenge statement:
- Blocking issues found after active challenge.
```

## Edge Cases

- compute risk is documented in `key_decisions.md` but not reflected in the backend spec
- the prototype is fast only because it uses a tiny dataset sample
- the API looks clean but quietly requires over-fetching to power the UI

## Stop Conditions

- stop and write `EFFICIENCY_SPEC_REVIEW_BLOCKER` if the docs are too incomplete to score safely
- stop and write `EFFICIENCY_SPEC_REVIEW_BLOCKER` if continuing would require inventing missing scale assumptions

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
