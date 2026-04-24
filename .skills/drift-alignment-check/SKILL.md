---
name: drift-alignment-check
description: Review a completed slice for drift against the locked product, UX, API, and data decisions without re-implementing it. Use during Step 3 for independent drift review.
---

# Drift Alignment Check

## Purpose

Review a completed slice for drift against the locked product, UX, API, and data decisions without re-implementing it. Use during Step 3 for independent drift review.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current review packet
2. locked planning docs named in the packet
3. implementation files named in the packet
4. relevant implementation progress entries
5. relevant `ProjectDescription/key_decisions.md` entries

If any input is missing, stop and write:

```text
DRIFT_REVIEW_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
DRIFT_REVIEW_PREFLIGHT
Review ID:
Locked docs to compare:
Decision IDs reviewed:
Implementation surface under review:
Main drift risks expected:
Release candidate impacted:
```

## Execution Rules

### Scope

- stay within the triggering context for `drift-alignment-check` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. read the review packet
2. inspect the locked specs and key decisions for the slice
3. inspect the touched implementation and implementation progress entries
4. compare visible behavior, API shape, data assumptions, and decision-memory constraints against the locked plan
5. flag unjustified complexity added without clear product, performance, or maintainability benefit
6. report findings ordered by severity with explicit evidence
7. update `docs/review/review_log.md`
8. update `docs/review/release_gate.md` if release readiness is affected

## Context Boundary Rules

### Must Read

- assigned review packet
- locked docs listed in the packet
- relevant `ProjectDescription/key_decisions.md` entries named in the packet
- implementation files and progress entries listed in the packet

### May Read

- directly related tests
- directly related API schemas or types

### Must Not Read

- unrelated planning docs
- unrelated implementation modules
- unrelated review entries

## Required Findings Categories

- product drift
- UX drift
- API contract drift
- data assumption drift
- prototype non-reuse violations

## Guardrails

- keep review independent from implementation
- do not propose product redesign as a review fix
- distinguish accepted risk from unplanned drift
- call out unjustified complexity as drift when it increases system cost without clear benefit

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
DRIFT_ALIGNMENT_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Report

Write this block at the end of the skill run:

```text
DRIFT_ALIGNMENT_CHECK_COMPLETION_REPORT
Skill: drift-alignment-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Drift Alignment Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- severity-ordered findings or an explicit no-findings result
- updated `docs/review/review_log.md`
- updated `docs/review/release_gate.md` when release readiness changes

## Example Output

```text
DRIFT_REVIEW_RESULT
Finding severity: high
Issue: API response adds undocumented `sourceLabel` field
Locked source reviewed: backend_api_design_spec.md v1
Decision IDs reviewed: KD-004
Evidence: route implementation returns field not present in locked contract
Disposition: blocks_release
Confidence: high
```

## Edge Cases

- the implementation differs from the prototype in acceptable ways because prototype code was disposable
- a difference is documented accepted risk rather than drift
- no drift is found and the review still needs a trace entry

## Stop Conditions

- stop and write `DRIFT_REVIEW_BLOCKER` if the locked specs or reviewed packet are too incomplete to judge drift responsibly
- stop and write `DRIFT_REVIEW_BLOCKER` if independence is compromised because the reviewer would need to implement the fix to continue

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
