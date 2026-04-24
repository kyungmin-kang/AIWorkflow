---
name: pm-execution-readiness-review
description: Run the PM-side execution-plan review during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the execution plan and task packets are actually ready for constrained production execution.
---

# PM Execution Readiness Review

## Purpose

Run the PM-side execution-plan review during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the execution plan and task packets are actually ready for constrained production execution.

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

If any input is missing, stop and write:

```text
PM_EXECUTION_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
PM_EXECUTION_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Plan phases reviewed:
Task packets reviewed:
Main dependency risks expected:
Main drift risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/execution/implementation_plan.md`
- task packets named by the packet

### May Read

- `ProjectDescription/key_decisions.md` when task ordering depends on a locked tradeoff
- locked specs named by the packet when validating that task `Needs` are sufficient

### Must Not Read

- prototype code
- production implementation code
- unrelated planning docs
- unrelated task packets

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
PM_EXECUTION_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review task breakdown quality, dependency order, vertical slices, validation coverage, and bounded context
- review whether each task is truly executable rather than exploratory
- treat broad or ambiguous `Needs` lists as drift risk

### Readiness Challenge

- challenge tasks that produce invisible progress only
- challenge tasks that require silent design decisions during execution
- challenge validation steps that do not prove the user-visible outcome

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
PM_EXECUTION_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
PM_EXECUTION_READINESS_REVIEW_COMPLETION_REPORT
Skill: pm-execution-readiness-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `PM Execution Readiness Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `PM_EXECUTION_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: PM Reviewer
Artifact bundle: execution-plan bundle
Component: implementation_plan.md
Score: 8.3 / 10
Breakdown:
- correctness: 8.5
- completeness: 8.0
- clarity: 8.0
- efficiency awareness: 8.0
- risk visibility: 9.0
Verdict: CONDITIONAL
Critical issues (blocking):
- The first execution slice depends on decisions that are not included in its packet `Needs`.
Top 3 issues:
- Task boundaries are too broad
- Dependency order hides one integration blocker
- Validation proves code changes, not user-visible progress
High ROI fixes:
- Split the first slice and tighten the packet `Needs` to the exact locked sections.
Optional improvements:
- Add one explicit rollback scenario to the highest-risk task.
Why this matters (non-technical explanation):
- The build team can only move predictably if each task says exactly what to read and what success looks like.
If ignored, what breaks:
- Execution agents will start guessing, which creates drift and inconsistent slice quality.
Active challenge statement:
- Blocking issues found after active challenge.
```

## Edge Cases

- tasks are vertically sliced but validation is too weak to prove the slice works
- the plan is clear overall but one dependency order creates a hidden blocker
- packets are structurally valid but still too broad for constrained execution

## Stop Conditions

- stop and write `PM_EXECUTION_REVIEW_BLOCKER` if the plan or packets are too incomplete to score safely
- stop and write `PM_EXECUTION_REVIEW_BLOCKER` if continuing would require inventing missing execution detail

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
