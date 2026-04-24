---
name: prototype-integration-check
description: Verify that the prototype frontend, API, backend, and sampled data work together coherently. Use during Step 1 to catch bad seams before planning lock.
---

# Prototype Integration Check

## Purpose

Verify that the prototype frontend, API, backend, and sampled data work together coherently. Use during Step 1 to catch bad seams before planning lock.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current prototype flow definition
2. relevant frontend/API/backend planning docs
3. sampled data evidence for the flow
4. current blocker list in `ProjectDescription/key_decisions.md`

If any input is missing, stop and write:

```text
PROTOTYPE_INTEGRATION_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before tracing the end-to-end seam, write:

```text
PROTOTYPE_INTEGRATION_STRATEGY
Flow under test:
UI entry point:
API hop:
Backend/data hop:
Seams most likely to fail:
Docs likely to need updates:
```

## Execution Rules

### Flow Trace

- follow one real user path from entry state to visible outcome without skipping hops
- name each seam explicitly: UI state, API contract, backend behavior, and data dependency
- treat “probably fine” as unverified until the seam is traced with evidence

### Failure Classification

- classify each seam as `confirmed`, `friction`, or `blocked`
- if the seam failure is really a product mistake rather than an implementation mismatch, push it into planning instead of patching the prototype silently
- if a seam works only because of a prototype shortcut, classify it as `friction` or `blocked`, not `confirmed`

### Evidence

- write one `INTEGRATION_TRACE_MATRIX` for the full path
- write one `SEAM_FAILURE_NOTE` per failing seam
- write one `DOC_UPDATE_SET` naming every spec or decision file that must change before planning lock

## Workflow

1. pick the primary user flow and write `INTEGRATION_TRACE_MATRIX`
2. trace the full path from UI action to API to backend to data, marking each seam as `confirmed`, `friction`, or `blocked`
3. write `SEAM_FAILURE_NOTE` for every non-confirmed seam
4. assemble `DOC_UPDATE_SET` for the specs or key decisions that must change
5. push every real blocker into `ProjectDescription/key_decisions.md`

## Context Boundary Rules

### Must Read

- planning docs for the current prototype flow
- sampled data evidence for that flow
- current blocker list

### May Read

- directly related prototype files
- directly related source metadata

### Must Not Read

- unrelated prototype surfaces
- unrelated production modules
- unrelated review artifacts

## Output

- confirmed seams
- rejected seams
- doc updates required before planning lock

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
PROTOTYPE_INTEGRATION_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the primary user flow has been traced end to end
- each failing seam is attached to a doc update or blocker

## Completion Report

Write this block at the end of the skill run:

```text
PROTOTYPE_INTEGRATION_CHECK_COMPLETION_REPORT
Skill: prototype-integration-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Prototype Integration Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- one end-to-end seam review for the primary user flow
- a list of confirmed seams and failing seams
- doc updates or blocker entries for every failing seam
- `INTEGRATION_TRACE_MATRIX`
- `SEAM_FAILURE_NOTE` for each failing seam
- `DOC_UPDATE_SET`

## Example Output

```text
PROTOTYPE_INTEGRATION_REPORT
Primary flow: upload -> parse -> summary view
Confirmed seams:
- API payload shape matches frontend needs
- backend transform handles sampled edge cases
Rejected seams:
- summary view assumes a field absent from parsed source
Required doc updates:
- backend_api_design_spec.md
- frontend_spec.md
```

## Edge Cases

- the UI path works but depends on a backend transformation too expensive at scale
- a seam fails because the product flow is wrong, not because code is incomplete
- one failing seam affects several downstream planning docs

## Stop Conditions

- stop and write `PROTOTYPE_INTEGRATION_BLOCKER` if the primary flow cannot be traced end to end
- stop and write `PROTOTYPE_INTEGRATION_BLOCKER` if a seam failure would change a locked planning assumption rather than a local implementation detail

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
