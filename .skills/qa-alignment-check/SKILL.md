---
name: qa-alignment-check
description: Review a completed slice for user-visible correctness, spec alignment, and regression risk without re-implementing it. Use during Step 3 or independent slice review.
---

# QA Alignment Check

## Purpose

Review a completed slice for user-visible correctness, spec alignment, and regression risk without re-implementing it. Use during Step 3 or independent slice review.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current review packet
2. locked spec sections for the slice
3. implementation or validation evidence named in the packet
4. release candidate identifier if ship readiness is in scope

If any input is missing, stop and write:

```text
QA_REVIEW_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
QA_REVIEW_PREFLIGHT
Review ID:
Slice under review:
Decision IDs reviewed:
Expected visible states:
Evidence available:
Main regression risks:
```

## Execution Rules

### Scope

- stay within the triggering context for `qa-alignment-check` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. read the review packet
2. inspect the locked spec for the slice
3. inspect the touched implementation and validation evidence
4. verify visible behavior, states, and regressions
5. report findings ordered by severity
6. update `docs/review/review_log.md`
7. update `docs/review/release_gate.md` if release readiness is affected

## Context Boundary Rules

### Must Read

- assigned review packet
- locked spec sections listed in the packet
- implementation or validation evidence listed in the packet

### May Read

- directly related tests
- directly related API schemas or types

### Must Not Read

- unrelated planning docs
- unrelated modules
- unrelated review entries

## Guardrails

- keep review independent from implementation
- focus on observable behavior and spec alignment
- flag visible complexity or flow expansion that adds user burden without clear benefit

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
QA_ALIGNMENT_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- repro steps or review method are explicit
- findings are severity-ordered
- review log is updated

## Completion Report

Write this block at the end of the skill run:

```text
QA_ALIGNMENT_CHECK_COMPLETION_REPORT
Skill: qa-alignment-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `QA Alignment Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- severity-ordered QA findings or explicit pass result
- repro steps or review method
- updated `docs/review/review_log.md`
- updated `docs/review/release_gate.md` if ship readiness changes

## Example Output

```text
QA_REVIEW_RESULT
Scenario: search with no matches
Observed: spinner never resolves to empty state
Expected: empty-state copy per frontend spec
Severity: medium
Disposition: requires_follow_up
Confidence: medium
```

## Edge Cases

- visible behavior is correct in success state but missing loading, empty, or error coverage
- implementation evidence exists but the reviewer cannot fully reproduce the flow
- a regression appears outside the immediate feature but on a directly touched path

## Stop Conditions

- stop and write `QA_REVIEW_BLOCKER` if the packet scope or validation evidence is too incomplete to assess user-visible behavior
- stop and write `QA_REVIEW_BLOCKER` if continuing would require changing implementation instead of reviewing it

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
