---
name: prototype-backend-api
description: Define and prove a prototype backend plus API boundary against small real data before locking the production contract. Use when validating serving shape, update logic, and over-fetching risk in Step 1.
---

# Prototype Backend API

## Purpose

Define and prove a prototype backend plus API boundary against small real data before locking the production contract. Use when validating serving shape, update logic, and over-fetching risk in Step 1.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. `ProjectDescription/product_description.md`
2. `ProjectDescription/backend_spec.md`
3. `ProjectDescription/backend_api_design_spec.md`
4. `ProjectDescription/data_reality_check.md`

If any input is missing, stop and write:

```text
PROTOTYPE_API_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before sketching or validating the prototype boundary, write:

```text
PROTOTYPE_API_STRATEGY
Primary flow served:
Route or service boundary under review:
Real data dependency:
Known nullability or pagination questions:
Likely scale risk:
Docs expected to change:
```

## Execution Rules

### Contract Definition

- define the minimum request and response shape needed to serve the approved prototype flow
- name nullability, pagination, filtering, and sorting assumptions explicitly rather than leaving them implicit in examples
- if the frontend needs fields that would cause over-fetching or expensive joins, call that out before locking the route shape

### Serving Reality

- prove the contract against the sampled real data, not against invented payloads alone
- record which backend responsibilities belong in serving logic, precomputation, or update logic
- if a prototype convenience hides a production-serving problem, mark it as a blocker instead of treating it as “good enough for now”

### Evidence

- write `PROTOTYPE_ROUTE_CONTRACT` for each route or boundary reviewed
- write `OVERFETCH_AND_TRANSFORM_AUDIT` for the route
- write `PROTOTYPE_STORAGE_OR_UPDATE_RISK` when data update logic or storage assumptions are still weak

## Workflow

1. start from the approved product flow and write `PROTOTYPE_ROUTE_CONTRACT`
2. map the minimum backend responsibilities needed to support that flow
3. test the route contract against the sampled real data
4. write `OVERFETCH_AND_TRANSFORM_AUDIT` covering over-fetching, joins, and request-time transforms
5. write `PROTOTYPE_STORAGE_OR_UPDATE_RISK` when update logic or storage assumptions are not yet solid
6. update `backend_spec.md` and `backend_api_design_spec.md` with the proved contract and its constraints

## Context Boundary Rules

### Must Read

- current product, backend, API, and data-reality docs
- `prototype_environment_rules.md`
- task-packet-listed source metadata or prototype evidence

### May Read

- directly related prototype integration notes
- directly related dataset field summaries

### Must Not Read

- unrelated production modules
- unrelated review logs
- undocumented API patterns from unrelated product areas

## Guardrails

- do not leave response shapes implicit
- do not hide expensive joins or transformations
- do not assume prototype shortcuts are valid for production
- capture production-facing implications clearly enough that `prototype-to-production-mapper` or later planning can reuse them without re-deriving the same lessons

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
PROTOTYPE_BACKEND_API_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- route purpose, inputs, and response shape are explicit
- data dependencies are known
- contract mismatches and scale risks are documented

## Completion Report

Write this block at the end of the skill run:

```text
PROTOTYPE_BACKEND_API_COMPLETION_REPORT
Skill: prototype-backend-api
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Prototype Backend API` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `ProjectDescription/backend_spec.md`
- updated `ProjectDescription/backend_api_design_spec.md`
- any contract or storage blockers logged in `ProjectDescription/key_decisions.md`
- one `PROTOTYPE_ROUTE_CONTRACT` per route reviewed
- one `OVERFETCH_AND_TRANSFORM_AUDIT` per route reviewed
- `PROTOTYPE_STORAGE_OR_UPDATE_RISK` when applicable

## Example Output

```text
PROTOTYPE_API_DECISION
Route: GET /records
Inputs: q, page, page_size
Response shape: { items, total_count, next_page }
Known risk: full-text sort would require precomputation at scale
Decision impact: pagination contract locked before rebuild
```

## Edge Cases

- the frontend needs a field that would force over-fetching if exposed directly
- sampled data exposes nullability that the initial API sketch ignored
- storage assumptions differ between prototype convenience and production feasibility

## Stop Conditions

- stop and write `PROTOTYPE_API_BLOCKER` if response shape, update logic, or storage assumptions remain ambiguous
- stop and write `PROTOTYPE_API_BLOCKER` if the prototype API cannot serve the approved user flow without a contract rewrite

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
