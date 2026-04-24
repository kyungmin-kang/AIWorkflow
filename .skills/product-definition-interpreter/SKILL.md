---
name: product-definition-interpreter
description: Convert messy product ideas into a transparent planning draft that separates user input, interpretation, agent suggestions, and open questions. Use before product-definition when the source input is too unstructured to trust directly.
---

# Product Definition Interpreter

## Purpose

Convert messy product ideas into a transparent planning draft that separates user input, interpretation, agent suggestions, and open questions. Use before product-definition when the source input is too unstructured to trust directly.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. raw user product idea
2. any explicit constraints already given by the user
3. the target output destination or downstream planning artifact

If any required input is missing, stop and write:

```text
PRODUCT_DEFINITION_INTERPRETER_BLOCKER
Missing input:
Why it cannot be derived:
What is needed:
```

## Required Pre-Execution Checkpoint

Before interpreting the idea, write:

```text
PRODUCT_DEFINITION_INTERPRETER_PREFLIGHT
Input source:
Main product ambiguity:
Main scope ambiguity:
Main data ambiguity:
Risk of hidden assumptions:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- the raw user idea
- any explicit user constraints already provided

### May Read

- one downstream planning template if needed to shape the output

### Must Not Read

- unrelated specs
- unrelated implementation code
- unrelated planning artifacts

### Escape Hatch

If one missing source document is required to interpret the idea safely, stop and write:

```text
PRODUCT_DEFINITION_INTERPRETER_CONTEXT_REQUEST
Needed file:
Why the current boundary is insufficient:
Risk of proceeding without it:
```

## Execution Rules

### Separation Rule

- anything directly from the user goes under `[FROM USER]`
- any cleaned-up restatement of the same idea goes under `[INTERPRETED]`
- any new idea from the agent goes under `[SUGGESTED]`
- unresolved gaps go under `[OPEN QUESTIONS]`

### Scope Rule

- organize the idea into a planning-ready structure
- do not finalize the product definition
- do not hide assumptions inside interpreted text

### Data Rule

- mention likely data sources only as candidates
- explicitly mark them as requiring data reality check
- do not assume availability, schema quality, or licensing safety

## Validation Requirements

1. every section must separate user input, interpretation, suggestion, and open questions
2. no new idea may appear outside `[SUGGESTED]`
3. any important ambiguity must appear under `[OPEN QUESTIONS]`
4. the output must be usable as a handoff into deeper planning

If validation cannot be completed, write:

```text
PRODUCT_DEFINITION_INTERPRETER_VALIDATION_BLOCKER
Missing validation:
Why it cannot be completed:
Risk if ignored:
```

## Completion Report

Write this block at the end of the skill run:

```text
PRODUCT_DEFINITION_INTERPRETER_COMPLETION_REPORT
Skill: product-definition-interpreter
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Product Definition Interpreter` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `PRODUCT_DEFINITION_INTERPRETER_PREFLIGHT`
- structured product-definition draft
- `SUMMARY OF AGENT CONTRIBUTION`

## Example Output

```text
SECTION NAME: Core Use Cases
[FROM USER]
- People want to compare neighborhoods before moving.
[INTERPRETED]
- The product helps users evaluate candidate neighborhoods side by side before choosing where to live.
[SUGGESTED]
- Add one saved-comparison flow for returning users.
[KNOWN DATA SOURCES (if applicable)]
- ACS demographic data (requires data reality check)
[OPEN QUESTIONS]
- Is the first version for renters only, or renters and buyers?
```

## Edge Cases

- the user idea is internally inconsistent
- the user provides product goals but no clear target user
- the user mentions likely data sources but not whether they are required or optional

## Stop Conditions

- stop and write `PRODUCT_DEFINITION_INTERPRETER_BLOCKER` if the input is too incomplete to separate interpretation from invention
- stop and write `PRODUCT_DEFINITION_INTERPRETER_BLOCKER` if continuing would require silently inventing core product intent

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
