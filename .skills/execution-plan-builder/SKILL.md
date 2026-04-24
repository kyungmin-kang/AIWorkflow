---
name: execution-plan-builder
description: Turn locked planning outputs into a phased implementation plan with bounded tasks, narrow needs lists, validation, success criteria, and task packet references. Use after planning lock and before constrained execution.
---

# Execution Plan Builder

## Purpose

Turn locked planning outputs into a phased implementation plan with bounded tasks, narrow needs lists, validation, success criteria, and task packet references. Use after planning lock and before constrained execution.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. locked planning docs listed in the task packet
2. `docs/execution/implementation_plan.md`
3. applicable packet templates under `task_packets/templates/`
4. `docs/governance/harness_control.yaml`
5. `EXECUTION_HANDOFF_NOTES` from prototype-to-production mapping when the task follows prototype proof

If any input is missing, stop and write:

```text
EXECUTION_PLAN_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before editing the plan, write:

```text
EXECUTION_PLAN_STRATEGY
Locked docs being used:
Prototype-to-production handoff notes used:
Visible slices expected:
Candidate phase structure:
Tasks most likely to be too broad:
Routing constraints to preserve:
Validation shape to enforce:
```

## Execution Rules

### Task Boundary Design

- every task must be small enough that the assigned execution agent can act without reading beyond the packet boundary
- split tasks when one packet would otherwise require both architectural design and implementation
- prefer vertical slices that produce visible user-facing progress over invisible plumbing-only work

### Packet Quality

- each task must have a concrete `Needs` list that points to exact docs, sections, or files
- each task must have validation that proves the slice outcome, not just that code changed
- each task must preserve the correct step, agent, and default-skill routing without forcing execution agents to reinterpret the plan

### Evidence

- write one `TASK_BOUNDARY_JUSTIFICATION` per task
- write one `PACKET_NEEDS_AUDIT` for the phase or plan section being generated
- write one `VALIDATION_BUNDLE_SUMMARY` explaining how the plan proves visible progress

## Workflow

1. read the locked planning docs
2. read the prototype-to-production handoff notes when prototype learnings are part of the locked basis
3. create phases that preserve visible vertical-slice progress
4. break each phase into bounded tasks and write `TASK_BOUNDARY_JUSTIFICATION` for each
5. define `Needs`, decision dependencies, validation, and success criteria
6. write `PACKET_NEEDS_AUDIT` to verify packets stay narrow enough to avoid broad repo exploration
7. write `VALIDATION_BUNDLE_SUMMARY` to show how the plan proves visible progress
8. create or reference a task packet for each task

## Context Boundary Rules

### Must Read

- locked planning docs named in the task packet
- `docs/execution/implementation_plan.md`
- matching task packet templates
- `docs/governance/harness_control.yaml`
- `EXECUTION_HANDOFF_NOTES` when prototype-to-production mapping exists

### May Read

- `docs/governance/agent_routing_table.md`
- `docs/governance/agent_skill_routing.md`
- prior planning progress entries directly tied to planning lock

### Must Not Read

- deprecated prototype implementation code
- unrelated production modules
- unrelated review artifacts

## Guardrails

- do not create vague tasks
- do not rely on prototype code as execution reference
- do not omit validation or success criteria
- do not force execution to re-derive prototype lessons already captured in mapper handoff notes

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
EXECUTION_PLAN_BUILDER_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- each task has a valid `Step`
- each task has a packet path
- each packet has a bounded `needs` list
- phases preserve visible progress

## Completion Report

Write this block at the end of the skill run:

```text
EXECUTION_PLAN_BUILDER_COMPLETION_REPORT
Skill: execution-plan-builder
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Execution Plan Builder` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `docs/execution/implementation_plan.md`
- one task packet per non-template task or a valid packet reference
- a dependency order that preserves visible vertical-slice progress
- decision dependencies and mapper handoff notes carried into the relevant execution packets
- one `TASK_BOUNDARY_JUSTIFICATION` per generated task
- `PACKET_NEEDS_AUDIT`
- `VALIDATION_BUNDLE_SUMMARY`

## Example Output

```text
EXECUTION_PLAN_SUMMARY
Phase: Phase 1 — Search Slice
Task: E1-T1
Step: PRODUCTION_EXECUTION
Agent: frontend_execution_agent
Skill: vertical-slice-implementation
Needs:
- ProjectDescription/frontend_spec.md#search-results
- ProjectDescription/backend_api_design_spec.md#search-route
Validation:
- render loading, empty, success, error states
```

## Edge Cases

- one task is too broad and would force whole-repo exploration
- a visible slice depends on a planning task still not locked
- the best task boundary crosses frontend, API, and backend and should be split into sequential packets

## Stop Conditions

- stop and write `EXECUTION_PLAN_BLOCKER` if a task cannot be made bounded without reopening planning
- stop and write `EXECUTION_PLAN_BLOCKER` if execution packets would need to read broad undocumented context to succeed

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
