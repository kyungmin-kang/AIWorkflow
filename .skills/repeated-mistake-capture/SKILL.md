---
name: repeated-mistake-capture
description: Convert a repeated failure or repeated user-correction pattern into a documented prevention mechanism such as a rule, checklist, skill update, or preference capture. Use when the same governance problem keeps recurring and needs a durable fix.
---

# Repeated Mistake Capture

## Purpose

Turn repeated mistakes or repeated user-correction patterns into durable governance updates that reduce recurrence.

Use this skill for governance follow-up work when the same failure mode, repeated dissatisfaction pattern, or routing mistake has enough evidence to justify a system change.

Do not use this skill to:

- patch one-off implementation bugs
- invent a new governance rule without repeated evidence

## Required Inputs

1. documented repeated pattern with count
2. current `docs/governance/repeated_mistakes.md`
3. current `docs/governance/skill_feedback_log.md` when the pattern points to a skill weakness
4. candidate prevention mechanism
5. changed file list for the prevention work

If any input is missing, stop and write:

```text
REPEATED_MISTAKE_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before writing the governance update, write:

```text
REPEATED_MISTAKE_PREFLIGHT
Pattern under review:
Observed count:
Suspected root cause:
Prevention mechanism candidate:
Files likely to change:
```

## Execution Rules

### Scope

- treat repeated mistakes and repeated user-correction patterns as eligible inputs when the underlying governance failure is materially the same
- do not collapse unrelated frustrations into one pattern just to clear the count threshold

### Evidence

- require at least four materially similar occurrences before promoting the pattern into a durable prevention mechanism
- preserve enough concrete examples that a reviewer can see why the update is justified

### Prevention Choice

- choose the smallest prevention mechanism that would have prevented recurrence
- use rule or checklist changes for governance drift, skill changes for reusable workflow failures, and agent changes only when the failure is in role behavior
- when the prevention mechanism is a skill change, create or update a matching entry in `docs/governance/skill_feedback_log.md`

## Workflow

1. confirm the same mistake or preference correction happened more than three times
2. document it in `docs/governance/repeated_mistakes.md`
3. if the pattern reveals a skill weakness, add or update the corresponding entry in `docs/governance/skill_feedback_log.md`
4. identify the root cause
5. add or update the smallest prevention mechanism that would have stopped it
6. record the changed file paths

## Context Boundary Rules

### Must Read

- `docs/governance/repeated_mistakes.md`
- the concrete mistake evidence
- the files being updated as prevention

### May Read

- directly related task packets
- directly related review findings

### Must Not Read

- unrelated planning docs
- unrelated implementation modules

## Guardrails

- do not overreact to a one-off mistake
- prevention must be concrete, not vague advice

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
REPEATED_MISTAKE_CAPTURE_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the count is at least four
- the root cause is named
- the prevention mechanism was actually added

## Completion Report

Write this block at the end of the skill run:

```text
REPEATED_MISTAKE_CAPTURE_COMPLETION_REPORT
Skill: repeated-mistake-capture
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Repeated Mistake Capture` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `docs/governance/repeated_mistakes.md`
- updated `docs/governance/skill_feedback_log.md` when the pattern points to a skill weakness
- changed prevention mechanism file paths
- explicit root cause statement

## Example Output

```text
REPEATED_MISTAKE_CAPTURE
Pattern: execution packets repeatedly omitted log targets
Count: 4
Root cause: packet schema did not enforce log target presence
Prevention added: consistency check + packet schema update
Files changed: docs/templates/task_packet_schema.md, bin/check-harness-consistency.sh
```

## Edge Cases

- several similar mistakes are actually different root causes and should not be merged
- the recurring issue belongs in an agent file, not a skill; route the prevention work to `create-agent`
- the recurring issue is a stable user preference rather than an implementation mistake; keep the evidence and proposed rule wording explicit
- the count threshold is not met and the issue should stay as an observation

## Stop Conditions

- stop and write `REPEATED_MISTAKE_BLOCKER` if the pattern count is under four
- stop and write `REPEATED_MISTAKE_BLOCKER` if no concrete prevention mechanism can be named

## Battle-Test Update Hook

When the repeated failure is really a skill-quality gap, add or update an entry in `docs/governance/skill_feedback_log.md`, then route the fix through `skill-authoring`. Do not mark the entry converted until the skill and any related checks are updated and the harness checks are green.
