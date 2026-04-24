---
name: prototype-to-production-mapper
description: Translate proven prototype behavior, prototype data flow, and prototype shortcuts into production contracts, architecture constraints, and execution handoff notes. Use during planning after prototype proof and before final execution-task decomposition.
---

# Prototype To Production Mapper

## Purpose

Translate proven prototype behavior, prototype data flow, and prototype shortcuts into production contracts, architecture constraints, and execution handoff notes. Use during planning after prototype proof and before final execution-task decomposition.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. approved prototype behavior or proof notes
2. locked or near-locked product, frontend, backend, and API planning docs
3. current `ProjectDescription/key_decisions.md`
4. relevant prototype seam findings or shortcut notes

If any input is missing, stop and write:

```text
PROTOTYPE_TO_PRODUCTION_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before mapping prototype evidence into production guidance, write:

```text
PROTOTYPE_TO_PRODUCTION_PREFLIGHT
Prototype flow being translated:
Production surfaces affected:
Prototype shortcuts already known:
Likely production constraints:
Execution handoff consumers:
```

## Execution Rules

### Scope

- stay within the triggering context for `prototype-to-production-mapper` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. restate the proven prototype behavior and real seam evidence
2. map prototype data flow to production service and contract implications
3. identify shortcuts that must be removed before production execution
4. record known failures that execution must not reintroduce
5. write execution handoff notes for bounded implementation planning

## Context Boundary Rules

### Must Read

- approved prototype evidence for the flow
- current product, frontend, backend, and API planning docs
- current `ProjectDescription/key_decisions.md`

### May Read

- directly related prototype integration notes
- directly related data-reality findings

### Must Not Read

- unrelated implementation modules
- unrelated prototype surfaces
- unrelated review artifacts

## Guardrails

- prototype code is evidence, not production source
- do not translate prototype convenience into production defaults
- do not re-solve problems that the prototype already proved or disproved

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
PROTOTYPE_TO_PRODUCTION_MAPPER_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Report

Write this block at the end of the skill run:

```text
PROTOTYPE_TO_PRODUCTION_MAPPER_COMPLETION_REPORT
Skill: prototype-to-production-mapper
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Prototype To Production Mapper` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- `PROTOTYPE_TO_PRODUCTION_MAP`
- `PRODUCTION_CONTRACT_IMPLICATIONS`
- `PROTOTYPE_SHORTCUTS_TO_REMOVE`
- `KNOWN_FAILURES_NOT_TO_REINTRODUCE`
- `EXECUTION_HANDOFF_NOTES`

## Example Output

```text
PROTOTYPE_TO_PRODUCTION_MAP
Prototype behavior: search results render from paginated API response
Production contract implication: preserve server-side pagination and empty-state semantics
Shortcut to remove: request-time full-history scan for sort order
Known failure not to reintroduce: prototype omitted null-title handling and broke result rendering
Execution handoff: task packets must read KD-004 and backend_api_design_spec search route section
```

## Edge Cases

- the prototype proved UI behavior but not the production-serving path
- a shortcut was acceptable in prototype but becomes a hard production blocker
- a prototype result is ambiguous and should become a decision-memory entry rather than a production handoff note

## Stop Conditions

- stop and write `PROTOTYPE_TO_PRODUCTION_BLOCKER` if the prototype evidence is too weak to support a production translation
- stop and write `PROTOTYPE_TO_PRODUCTION_BLOCKER` if the production implications would reopen an unresolved decision without explicit handling in `key_decisions.md`

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
