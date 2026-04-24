---
name: drift-check
description: Run an occasional packeted drift audit that compares implementation behavior, product definition, API contracts, and decision-memory entries for silent divergence or unintended scope expansion. Use under drift_reviewer during review, not on every task.
---

# Drift Check

## Purpose

Run an occasional packeted drift audit that compares implementation behavior, product definition, API contracts, and decision-memory entries for silent divergence or unintended scope expansion. Use under drift_reviewer during review, not on every task.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current review packet
2. locked product, API, and data specs named in the packet
3. relevant `ProjectDescription/key_decisions.md` entries
4. implementation files and execution evidence named in the packet

If any input is missing, stop and write:

```text
DRIFT_CHECK_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before running the drift audit, write:

```text
DRIFT_CHECK_PREFLIGHT
Review ID:
Slice or release surface under review:
Decision IDs in scope:
Most likely silent divergence risks:
Reason this drift check is being run now:
```

## Execution Rules

### Scope

- stay within the triggering context for `drift-check` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. read the review packet and scoped decision-memory entries
2. compare current implementation behavior against product and API expectations
3. compare current implementation behavior against the in-scope decision entries
4. identify silent divergence and unintended scope expansion
5. record disposition in the review log and release gate when applicable

## Context Boundary Rules

### Must Read

- assigned review packet
- locked specs named in the packet
- in-scope `ProjectDescription/key_decisions.md` entries
- implementation files and progress entries named in the packet

### May Read

- directly related tests
- directly related review entries for the same slice or release candidate

### Must Not Read

- unrelated planning docs
- unrelated implementation modules
- unrelated review artifacts

## Guardrails

- use this periodically, not on every task
- keep review independent from implementation
- distinguish accepted change from silent drift

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
DRIFT_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Report

Write this block at the end of the skill run:

```text
DRIFT_CHECK_COMPLETION_REPORT
Skill: drift-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Drift Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `DRIFT_CHECK_RESULT`
- silent divergence findings
- unintended scope expansion findings
- affected decision IDs
- updated `docs/review/review_log.md`
- updated `docs/review/release_gate.md` when release readiness changes

## Example Output

```text
DRIFT_CHECK_RESULT
Decision IDs reviewed: KD-002, KD-007
Silent divergence: endpoint now returns optional metadata not present in the locked contract
Scope expansion: admin-only filter exposed in general search flow
Disposition: requires_follow_up
Confidence: medium
```

## Edge Cases

- the implementation changed intentionally and the decision entry was updated first
- multiple tasks touched the same slice and only together reveal the divergence
- the current packet lacks enough decision-memory context to separate drift from an approved change

## Stop Conditions

- stop and write `DRIFT_CHECK_BLOCKER` if the scoped decision entries or locked docs are too incomplete to judge drift responsibly
- stop and write `DRIFT_CHECK_BLOCKER` if continuing would require redesigning or fixing implementation instead of reviewing it

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
