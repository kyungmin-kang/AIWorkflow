---
name: implementation-strategy
description: Produce the mandatory pre-coding reasoning checkpoint for an execution task before changing code. Use in Step 2 for every bounded task packet.
---

# Implementation Strategy

## Purpose

Produce the mandatory pre-coding reasoning checkpoint for an execution task before changing code. Use in Step 2 for every bounded task packet.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current execution task packet
2. locked spec sections listed in the packet `Must Read`
3. in-scope code files listed in the packet
4. `environment_and_execution_rules.md`

If any input is missing, stop and write:

```text
IMPLEMENTATION_STRATEGY_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before comparing naive and efficient approaches, write:

```text
IMPLEMENTATION_STRATEGY_PREFLIGHT
Task ID:
Locked decisions in scope:
Files allowed to inspect:
Expected visible output:
Main reuse candidates:
Known drift risks:
Simpler viable option considered:
```

Before coding, write:

- `Naive approach:`
- `Efficient approach:`
- `Reusable existing code/data/contracts:`
- `Simpler viable option considered:`
- `Why it was rejected or chosen:`
- `Chosen approach:`
- `Why this is efficient enough:`
- `Validation plan:`
- `Drift/blocker risk:`

## Context Boundary Rules

### Must Read

- the assigned execution task packet
- the packet `Must Read` files
- `environment_and_execution_rules.md`

### May Read

- directly imported files
- nearby tests
- nearby schemas or types

### Must Not Read

- unrelated planning docs
- deprecated prototype code
- unrelated modules outside packet scope

## Guardrails

- compare a naive path to a better path
- actively look for reusable code, data contracts, or patterns already in scope
- if a simpler solution satisfies product requirements, performance constraints, and maintainability needs, prefer it over a heavier abstraction
- stop if the chosen approach would change product, UX, API, data, storage, scope, or a major abstraction
- explicitly name the locked decision, contract, or packet need that the chosen approach preserves
- if no reusable code exists in scope, say so directly instead of leaving the reuse field vague

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
IMPLEMENTATION_STRATEGY_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the chosen approach is more efficient than the naive approach for a stated reason
- the simpler viable option was considered explicitly
- reusable code or contracts were checked explicitly
- drift risk is stated, not implied

## Completion Report

Write this block at the end of the skill run:

```text
IMPLEMENTATION_STRATEGY_COMPLETION_REPORT
Skill: implementation-strategy
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Implementation Strategy` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- a completed reasoning checkpoint for the current execution packet
- an explicit reuse check against in-scope code, contracts, or data
- a validation plan tied to the task packet and baseline validation bundle
- one explicit statement of which locked decision or contract the chosen approach is preserving

## Example Output

```text
IMPLEMENTATION_STRATEGY
Naive approach: fetch full dataset and filter client-side
Efficient approach: reuse existing paginated API contract and server-side filtering
Reusable existing code/data/contracts: search schema, paginated response type
Simpler viable option considered: keep the current endpoint and only add UI-side filtering
Why it was rejected or chosen: rejected because it would break locked server-side pagination and duplicate logic client-side
Chosen approach: extend existing API query path and wire UI to current contract
Why this is efficient enough: avoids recompute and preserves locked API shape
Validation plan: run containerized API test and verify visible behavior, contract stability, forbidden-file boundary, duplicate-logic absence, and no unnecessary recomputation
Drift/blocker risk: medium if requested sort field is not already in the locked contract
```

## Edge Cases

- the naive path is actually acceptable because the task is intentionally trivial
- no reusable code exists inside the packet boundary and that absence must be stated explicitly
- the efficient path would require changing a locked contract

## Execution Rules

### Scope

- stay within the triggering context for `implementation-strategy` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Stop Conditions

- stop and write `IMPLEMENTATION_STRATEGY_BLOCKER` if no bounded approach fits the current packet without reopening planning
- stop and write `IMPLEMENTATION_STRATEGY_BLOCKER` if the chosen efficient path would silently change UX, API, data, storage, or scope

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
