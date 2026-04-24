---
name: progress-update
description: Record execution progress in a consistent, low-anxiety format after every task. Use whenever a task starts, blocks, or completes.
---

# Progress Update

Update `docs/execution/implementation_progress.md` after every task.

## Purpose

Record execution progress in a consistent, low-anxiety format after every task. Use whenever a task starts, blocks, or completes.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. task ID
2. step and phase
3. current task status
4. files changed
5. validation result

If any input is missing, stop and write:

```text
PROGRESS_UPDATE_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before writing the entry, write:

```text
PROGRESS_UPDATE_PREFLIGHT
Task ID:
Current status:
Validation state:
Visible progress summary:
Blocker to record:
```

## Minimum Fields

- task ID
- step
- phase
- status
- date
- agent
- skill
- files changed
- validation result
- visible customer-facing progress
- blocker if any
- notes

## Guardrails

- do not skip blocked tasks
- do not mark completed without validation evidence
- keep the visible progress line understandable by a human reviewer

## Context Boundary Rules

### Must Read

- current execution task packet
- current implementation evidence
- `docs/execution/implementation_progress.md`

### May Read

- directly related validation output
- directly related review notes

### Must Not Read

- unrelated planning docs
- unrelated code modules

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
PROGRESS_UPDATE_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- step and phase are recorded
- changed files are named
- validation result is explicit

## Completion Report

Write this block at the end of the skill run:

```text
PROGRESS_UPDATE_COMPLETION_REPORT
Skill: progress-update
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Progress Update` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- one updated progress entry in `docs/execution/implementation_progress.md`
- explicit status and validation result
- visible customer-facing progress summary or explicit `none`

## Example Output

```text
PROGRESS_UPDATE_ENTRY
Task ID: E1-T2
Step: PRODUCTION_EXECUTION
Phase: Phase 1 — Search Slice
Status: completed
Files changed: app/search/page.tsx, app/api/search/route.ts
Validation result: containerized tests passed
Visible customer-facing progress: search results page now renders empty and success states
```

## Edge Cases

- a task is blocked before any files change and still needs a progress entry
- validation could not be run and the risk must be stated
- work is in progress with user-visible progress still `none`

## Execution Rules

### Status Discipline

- record the real task state, not the hoped-for state
- `completed` requires explicit validation evidence
- `blocked` requires the blocker to be understandable without opening code

### Low-Anxiety Reporting

- make the visible progress line understandable to a non-implementer
- if there is no visible user-facing progress yet, write `none` explicitly instead of leaving the field vague
- name risk or skipped validation plainly instead of hiding it inside notes

### Evidence

- update the log entry itself as the source of truth for task status
- keep task ID, step, phase, agent, skill, files changed, validation result, and blocker state synchronized with the packet and actual work performed

## Stop Conditions

- stop and write `PROGRESS_UPDATE_BLOCKER` if the task status or validation result cannot be stated explicitly
- stop and write `PROGRESS_UPDATE_BLOCKER` if the update would hide a blocker behind vague language

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
