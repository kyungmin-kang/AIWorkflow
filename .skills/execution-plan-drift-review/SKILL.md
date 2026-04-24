---
name: execution-plan-drift-review
description: Run an execution-plan drift review during PLAN_REVIEW_GATE. Use when the assigned drift reviewer must challenge whether the bounded execution plan and packets still require reinterpretation or fresh architecture thinking during implementation.
---

# Execution Plan Drift Review

## Purpose

Run an execution-plan drift review during PLAN_REVIEW_GATE. Use when the assigned drift reviewer must challenge whether the bounded execution plan and packets still require reinterpretation or fresh architecture thinking during implementation.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. `docs/execution/implementation_plan.md`
5. the task packets named by the packet
6. locked planning docs named by the packet

If any input is missing, stop and write:

```text
EXECUTION_PLAN_DRIFT_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
EXECUTION_PLAN_DRIFT_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Plan phases reviewed:
Task packets reviewed:
Main ambiguity risks expected:
Main reinterpretation risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md`
- task packets named by the packet
- locked planning docs named by the packet

### May Read

- `ProjectDescription/key_decisions.md` when ambiguity depends on an accepted tradeoff

### Must Not Read

- prototype code
- production implementation code
- unrelated planning docs
- unrelated task packets

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
EXECUTION_PLAN_DRIFT_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review whether execution agents can act without reinterpreting product, API, data, or storage intent
- review whether packet boundaries are narrow enough to prevent broad repo wandering
- treat fuzzy tasks as drift risk even if they are structurally valid

### Drift Challenge

- challenge tasks that require new design thinking instead of implementation
- challenge tasks with `Needs` lists that are too broad or too thin
- challenge ambiguous contracts, missing validations, and hidden blockers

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
EXECUTION_PLAN_DRIFT_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
EXECUTION_PLAN_DRIFT_REVIEW_COMPLETION_REPORT
Skill: execution-plan-drift-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Execution Plan Drift Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `EXECUTION_PLAN_DRIFT_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: Drift Reviewer
Artifact bundle: execution-plan bundle
Component: task packet set
Score: 9.0 / 10
Breakdown:
- correctness: 9.0
- completeness: 9.0
- clarity: 9.0
- efficiency awareness: 8.5
- risk visibility: 9.5
Verdict: PASS
Critical issues (blocking):
- none
Top 3 issues:
- Add one stronger note about prototype non-reuse in the highest-risk packet.
- Tighten one optional nearby-schema read boundary.
- Add one more validation example for the API slice.
High ROI fixes:
- Narrow the optional read list for the API slice packet.
Optional improvements:
- Add one line naming the exact progress entry expected after the first slice.
Why this matters (non-technical explanation):
- The build team can move quickly only if each task already answers the design questions they would otherwise reopen.
If ignored, what breaks:
- Execution slows down and drifts because implementers have to think through architecture instead of following the locked plan.
Active challenge statement:
- No blocking issues found after active challenge.
```

## Edge Cases

- packets are structurally complete but still too broad
- the plan is clear but one task still hides an API or storage reinterpretation
- ambiguity comes from a stale locked doc version rather than from the packet itself

## Stop Conditions

- stop and write `EXECUTION_PLAN_DRIFT_REVIEW_BLOCKER` if the plan or packets are too incomplete to score safely
- stop and write `EXECUTION_PLAN_DRIFT_REVIEW_BLOCKER` if continuing would require inventing missing execution guidance

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
