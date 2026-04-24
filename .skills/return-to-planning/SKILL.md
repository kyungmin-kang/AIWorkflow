---
name: return-to-planning
description: Stop execution cleanly when a task reveals a product, UX, API, data, storage, scope, or major abstraction issue that the locked plan does not cover. Use during Step 2 and Step 3 when the plan actually fails.
---

# Return To Planning

## Purpose

Stop execution cleanly when a task reveals a product, UX, API, data, storage, scope, or major abstraction issue that the locked plan does not cover. Use during Step 2 and Step 3 when the plan actually fails.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. blocked task packet
2. locked decision or spec section being violated
3. `docs/templates/return_to_planning_note_template.md`
4. affected file or task list

If any input is missing, stop and write:

```text
RETURN_TO_PLANNING_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before writing the note, write:

```text
RETURN_TO_PLANNING_PREFLIGHT
Blocked task:
Locked decision affected:
Why local implementation cannot resolve it:
Smallest coherent fix suspected:
Downstream impact expected:
Confidence:
```

## Trigger

Use this when the current task cannot be completed without changing a locked decision.

## Execution Rules

### Scope

- stay within the triggering context for `return-to-planning` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. stop only the current task
2. fill `docs/templates/return_to_planning_note_template.md`
3. explain why the current plan fails
4. present options
5. recommend the smallest fix that restores coherence

## Context Boundary Rules

### Must Read

- blocked task packet
- relevant locked planning doc sections
- `docs/templates/return_to_planning_note_template.md`

### May Read

- directly related progress log entry
- directly related review finding that triggered the blocker

### Must Not Read

- unrelated tasks or planning docs
- broad implementation areas outside the blocked slice

## Guardrails

- do not improvise around the blocker
- do not treat inconvenience as a planning blocker

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
RETURN_TO_PLANNING_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the blocker is tied to a locked decision
- options and recommendation are written
- affected tasks or files are named

## Completion Report

Write this block at the end of the skill run:

```text
RETURN_TO_PLANNING_COMPLETION_REPORT
Skill: return-to-planning
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Return To Planning` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- completed return-to-planning note based on `docs/templates/return_to_planning_note_template.md`
- explicit linkage to the blocked task ID and locked decision
- recommendation for the smallest coherent fix

## Example Output

```text
RETURN_TO_PLANNING
Issue: requested filter requires a new API field not present in the locked contract
Why the current plan fails: execution task assumes the field already exists
Options:
- expand the API contract and update affected packets
- remove the filter from the approved scope
Recommended option: expand the API contract before implementation resumes
Affected files or tasks: backend_api_design_spec.md, E2-T1, E2-T2
Risk if ignored: silent contract drift during implementation
```

## Edge Cases

- the blocker affects only the current task and should not halt the whole phase
- the blocker originates from a missing planning decision rather than a coding defect
- multiple packets depend on the same failing assumption and need a shared note

## Stop Conditions

- stop and write `RETURN_TO_PLANNING_BLOCKER` if the issue is only a local implementation inconvenience, not a locked-plan failure
- stop and write `RETURN_TO_PLANNING_BLOCKER` if the affected decision cannot be identified clearly enough to route back into planning

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
