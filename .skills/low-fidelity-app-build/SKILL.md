---
name: low-fidelity-app-build
description: Build a disposable low-fidelity app proof that aligns frontend, backend, API, and small real data before production execution starts. Use during Step 1 proof-building.
---

# Low-Fidelity App Build

## Purpose

Build a disposable low-fidelity app proof that aligns frontend, backend, API, and small real data before production execution starts. Use during Step 1 proof-building.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Goal

Prove the app once in disposable form to expose bad assumptions early.

## Required Inputs

1. `ProjectDescription/product_description.md`
2. `ProjectDescription/frontend_spec.md`
3. `ProjectDescription/backend_spec.md`
4. `ProjectDescription/backend_api_design_spec.md`
5. `ProjectDescription/data_reality_check.md`

If any input is missing, stop and write:

```text
LOW_FIDELITY_PROOF_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before building the proof, write:

```text
LOW_FIDELITY_PROOF_STRATEGY
Primary flow to prove:
Real data sample to use:
Minimal frontend surface:
Minimal API/backend surfaces:
Main assumption being tested:
Docs expected to change:
```

## Execution Rules

### Proof Scope

- prove one primary user flow end to end before expanding to secondary flows
- keep fidelity low on visuals and abstractions, but use real enough frontend/API/backend/data seams that false confidence is hard
- do not add “nice to have” screens or extra infrastructure that does not change the proof outcome

### Prototype Discipline

- prototype code is disposable evidence, not the seed of production code
- when a shortcut is used to make the proof possible, record it explicitly as `PROTOTYPE_SHORTCUT_USED` instead of leaving it implicit
- if a seam only works because of a shortcut, treat that seam as unproven

### Documentation

- every broken assumption must update a planning doc or a key decision entry in the same pass
- do not allow prototype learnings to stay trapped in code or local notes

### Evidence

- write one `PROOF_SLICE_PLAN` before building
- write one `PROOF_SEAM_RESULT` covering frontend, API, backend, and data alignment
- write one `PROOF_DOC_PATCH_LIST` naming every planning artifact changed because of the proof

## Workflow

1. read the product, frontend, backend, API, and data-reality docs and write `PROOF_SLICE_PLAN`
2. build the smallest integrated flow that exercises the core user-visible path using small real data
3. trace each seam and record whether it is proven, partly proven, or unproven in `PROOF_SEAM_RESULT`
4. document every shortcut used in `PROTOTYPE_SHORTCUT_USED`
5. update planning docs immediately using `PROOF_DOC_PATCH_LIST`
6. record blockers in `ProjectDescription/key_decisions.md` when a seam failure changes product, API, data, or storage assumptions

## Context Boundary Rules

### Must Read

- the planning docs for the current flow
- `prototype_environment_rules.md`
- any task-packet-listed prototype files

### May Read

- closely related prototype notes
- directly relevant source metadata

### Must Not Read

- unrelated production modules
- unrelated review artifacts
- prototype surfaces outside the current proof flow

## Guardrails

- prototype code is disposable
- prioritize end-to-end proof over polish
- prove the main flow with real constraints, not invented shortcuts

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
LOW_FIDELITY_APP_BUILD_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the core flow works end to end in disposable form
- frontend, API, backend, and data seams have all been exercised
- blockers are written back into planning docs

## Completion Report

Write this block at the end of the skill run:

```text
LOW_FIDELITY_APP_BUILD_COMPLETION_REPORT
Skill: low-fidelity-app-build
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Low-Fidelity App Build` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- disposable prototype evidence covering the main user flow
- updated planning docs reflecting prototype learnings
- blocker entries in `ProjectDescription/key_decisions.md` when the proof fails
- `PROOF_SLICE_PLAN`
- `PROOF_SEAM_RESULT`
- `PROOF_DOC_PATCH_LIST`
- `PROTOTYPE_SHORTCUT_USED` when a shortcut was needed

## Example Output

```text
LOW_FIDELITY_PROOF_REPORT
Flow proved: search -> result list -> detail panel
Real data sample used: 3000-row sampled feed
Validated seams:
- frontend renders top 3 states
- API shape is sufficient for summary cards
- backend can serve the needed filters
Broken seam:
- detail view needs a field not available in sampled source
```

## Edge Cases

- the lowest-fidelity viable proof still needs one real integration to be meaningful
- the prototype works visually but hides an invalid API or storage assumption
- a tempting prototype shortcut would make later rebuild decisions look falsely safe

## Stop Conditions

- stop and write `LOW_FIDELITY_PROOF_BLOCKER` if the main flow cannot be exercised with real sampled data
- stop and write `LOW_FIDELITY_PROOF_BLOCKER` if the proof requires inventing behavior not supported by the current planning docs

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
