---
name: pm-planning-alignment-review
description: Run the PM-side planning review during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked planning set still matches product intent, scope, and non-goals before execution planning is allowed.
---

# PM Planning Alignment Review

## Purpose

Run the PM-side planning review during PLAN_REVIEW_GATE. Use when the assigned reviewer must challenge whether the locked planning set still matches product intent, scope, and non-goals before execution planning is allowed.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current plan-review packet
2. `docs/review/review_gate_rules.md`
3. `docs/review/pre_execution_gate.md`
4. locked planning docs named by the packet

If any input is missing, stop and write:

```text
PM_PLANNING_REVIEW_BLOCKER
Issue:
Why current plan fails:
Options:
Recommended fix:
Affected docs:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
PM_PLANNING_REVIEW_PREFLIGHT
Review ID:
Artifact bundle:
Components reviewed:
Main product-intent risks expected:
Main scope-control risks expected:
Main hidden complexity risks expected:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- assigned plan-review packet
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- locked planning docs named by the packet

### May Read

- `ProjectDescription/key_decisions.md` when a scope tradeoff was explicitly accepted

### Must Not Read

- prototype code
- production implementation code
- unrelated task packets
- unrelated planning docs

### Escape Hatch

If a required source of truth is outside the packet boundary, stop and write:

```text
PM_PLANNING_REVIEW_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Scope

- review whether the plan still matches product intent and preserves the intended flows
- review whether non-goals are protected
- review whether complexity is being pushed into later execution

### PM Challenge

- challenge scope creep disguised as optional future work
- challenge where the plan sounds coherent technically but not as a product
- challenge missing validation of the core user flow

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
PM_PLANNING_REVIEW_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
PM_PLANNING_ALIGNMENT_REVIEW_COMPLETION_REPORT
Skill: pm-planning-alignment-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `PM Planning Alignment Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `PM_PLANNING_REVIEW_PREFLIGHT`
- `REVIEW OUTPUT`
- updated `docs/review/pre_execution_review_log.md`
- updated `docs/review/pre_execution_gate.md` when blocker state or gate status changes

## Example Output

```text
REVIEW OUTPUT
Review layer: PM Reviewer
Artifact bundle: product/functionality bundle
Component: planning bundle
Score: 8.8 / 10
Breakdown:
- correctness: 9.0
- completeness: 8.5
- clarity: 9.0
- efficiency awareness: 8.0
- risk visibility: 9.5
Verdict: PASS
Critical issues (blocking):
- none
Top 3 issues:
- Add one clearer non-goal for admin workflows.
- Make the primary success metric more visible.
- Link one accepted risk directly to key decisions.
High ROI fixes:
- Add one short scope-protection paragraph to the product description.
Optional improvements:
- Add a one-screen flow summary.
Why this matters (non-technical explanation):
- The team needs to be sure the plan still solves the intended product problem and does not quietly grow in scope.
If ignored, what breaks:
- Execution may build the wrong thing efficiently instead of building the right thing clearly.
Active challenge statement:
- No blocking issues found after active challenge.
```

## Edge Cases

- the technical plan is coherent but the product wedge is fuzzy
- the user flow is good but non-goals are weak enough to invite scope drift
- the plan is passable but still hides one high-risk assumption

## Stop Conditions

- stop and write `PM_PLANNING_REVIEW_BLOCKER` if the planning set is too incomplete to score safely
- stop and write `PM_PLANNING_REVIEW_BLOCKER` if continuing would require inventing product intent or scope detail

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
