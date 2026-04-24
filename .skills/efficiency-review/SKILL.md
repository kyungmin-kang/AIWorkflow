---
name: efficiency-review
description: Audit proof-stage decisions for duplicated logic, over-fetching, expensive full-scale paths, and abstractions worth locking before execution. Use before finalizing key decisions and the implementation plan.
---

# Efficiency Review

## Purpose

Audit proof-stage decisions for duplicated logic, over-fetching, expensive full-scale paths, and abstractions worth locking before execution. Use before finalizing key decisions and the implementation plan.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. relevant dataset, backend, and API planning docs
2. current blocker list in `ProjectDescription/key_decisions.md`
3. the flow or subsystem being audited

If any input is missing, stop and write:

```text
EFFICIENCY_REVIEW_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before auditing, write:

```text
EFFICIENCY_REVIEW_PREFLIGHT
Flow or subsystem under review:
Likely scale cliffs:
Likely duplication points:
Data size assumptions:
Docs expected to update:
```

## Execution Rules

### Scale Audit

- audit the full-data path, not just the prototype-sized path
- distinguish between cheap-on-sample and cheap-at-scale behavior explicitly
- call out request-time work, full-table scans, duplicated ingestion jobs, and UI-driven over-fetching separately

### Abstraction Discipline

- recommend an abstraction only when at least one concrete repeated problem justifies it
- if one explicit adapter or helper solves the current need, prefer that over a premature framework
- identify where no abstraction is the correct decision and write that down explicitly

### Evidence

- write one `EFFICIENCY_RISK_REGISTER` entry per real bottleneck or duplication risk
- write one `ABSTRACTION_DECISION_NOTE` per abstraction proposed or rejected
- copy execution-affecting risks into `ProjectDescription/key_decisions.md`

## Workflow

1. inspect data flow and API shaping
2. identify duplicated ingestion, transformation, or UI logic and write `EFFICIENCY_RISK_REGISTER` entries
3. identify work that is cheap in the sample but expensive at scale
4. write `ABSTRACTION_DECISION_NOTE` for every abstraction you propose or reject
5. add scale risks to `ProjectDescription/key_decisions.md`

## Context Boundary Rules

### Must Read

- relevant dataset, data-reality, backend, and API planning docs
- current `ProjectDescription/key_decisions.md`

### May Read

- directly related prototype evidence
- directly related planning progress entries

### Must Not Read

- unrelated implementation modules
- unrelated review artifacts

## Guardrails

- do not optimize prematurely without evidence
- do not ignore obvious scale cliffs
- if a simpler solution satisfies product requirements, performance constraints, and maintainability needs, prefer it over a heavier abstraction
- explicitly flag abstraction added without clear product, performance, or maintainability benefit

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
EFFICIENCY_REVIEW_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- duplicated logic risks are identified
- full-scale bottlenecks are documented
- recommended abstractions are evidence-backed

## Completion Report

Write this block at the end of the skill run:

```text
EFFICIENCY_REVIEW_COMPLETION_REPORT
Skill: efficiency-review
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Efficiency Review` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- an evidence-backed list of scale or duplication risks
- recommended abstractions or non-abstractions with reasons, including why simpler options were insufficient or sufficient
- any execution-affecting risks copied into `ProjectDescription/key_decisions.md`
- `EFFICIENCY_RISK_REGISTER`
- `ABSTRACTION_DECISION_NOTE`

## Example Output

```text
EFFICIENCY_REVIEW_SUMMARY
Duplication risk: two planned ingestion jobs repeat the same source normalization
Scale bottleneck: detail endpoint would trigger a full-history scan
Recommended abstraction: shared source normalizer service
Not recommended: generic query builder with no repeated use case yet
Simplicity note: keep one explicit adapter instead of introducing a generic orchestration layer
```

## Edge Cases

- the sample is cheap but the full dataset size makes the same path unsafe
- an abstraction feels elegant but only has one real caller
- a frontend convenience would force backend over-fetching

## Stop Conditions

- stop and write `EFFICIENCY_REVIEW_BLOCKER` if the current plan depends on a clearly unsafe full-scale path
- stop and write `EFFICIENCY_REVIEW_BLOCKER` if avoiding duplication requires a planning-level contract change

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
