---
name: vertical-slice-implementation
description: Implement exactly one bounded production vertical slice from an approved task packet. Use only during PRODUCTION_EXECUTION after planning has been locked. This skill prevents drift, unnecessary repo exploration, prototype-code contamination, and naive implementation. Do not use for open-ended planning, redesign, broad refactors, or exploratory prototyping.
---

# Vertical Slice Implementation

## Purpose

Implement one approved production slice with minimal drift.

A vertical slice must connect the relevant pieces needed for one visible product outcome, such as:

- backend data or serving logic
- API contract implementation
- frontend section or module
- tests or validation checks
- visible or manually inspectable path

Do not use this skill to:

- plan or redesign features
- build disposable prototypes
- refactor broadly across modules
- explore the repo without a bounded task

---

## Required Inputs

Before starting, confirm the task packet includes all of the following:

1. `Task ID`
2. `Step` — must be `PRODUCTION_EXECUTION`
3. `Phase`
4. `Assigned Agent` — must match `docs/governance/agent_routing_table.md`
5. `Assigned Skill` — must point to this skill
6. `Log Target` — must exist and match the step log target in harness control
7. `Goal` — single bounded outcome
8. `Must Read` — explicit list of required files
9. `May Read` — conditional list of related files
10. `Must Not Read` — explicit forbidden scope
11. `Pre-Coding Reasoning Checkpoint` — section must be present for agent to fill
12. `Validation Plan` — specific commands, checks, or assertions
13. `Return-to-Planning Trigger` — explicit stop conditions
14. Expected visible output — stated in the goal or progress update instructions

If any required input is missing, do not improvise. Stop and write a blocker note using the return-to-planning procedure.

---

## Context Boundary Rules

### Must Read

Read only the files explicitly listed in the packet's `Must Read` section, plus this skill file.

For data tasks: check `docs/execution/cold_storage_inventory.md` before accessing any dataset path. Prefer authoritative cold storage artifacts over new downloads. If a required dataset does not appear in the inventory, stop — do not create a new download without an updated inventory entry.

### May Read

You may read items in `May Read` only when directly needed to complete the task. Allowed examples:

- directly imported modules
- nearby tests for the touched module
- local type or schema definitions used by the slice
- adjacent component files in the same feature package

### Must Not Read

Do not read or rely on anything in `Must Not Read`.

Default forbidden areas unless explicitly allowed:

- unrelated modules or services
- deprecated prototype code
- broad planning archives
- unrelated frontend or backend areas
- old task drafts
- global repository search

### Escape Hatch

If completing the task truly requires context outside the allowed boundary, stop and write:

```
CONTEXT_EXPANSION_REQUEST
Needed context:
Why current boundary is insufficient:
Specific file or path requested:
Risk of proceeding without it:
```

Do not continue until the task packet's Must Read list is updated and approved.

---

## Required Pre-Execution Checkpoint

Before editing any file, write the following block in the task worklog. Every field must be filled explicitly. No field may be left blank or skipped.

```
IMPLEMENTATION STRATEGY
Task restatement:
Expected visible output:
Relevant locked decisions:
Reusable existing work:
Files expected to change:
Naive approach:
Why naive approach is insufficient or acceptable:
Efficient approach:
Shared logic, helpers, or contracts to reuse:
Data, API, and UX assumptions being preserved:
Chosen approach:
Why this is efficient enough:
Validation plan:
Drift risks:
Stop-condition check:
```

This is not a request for human approval. It is a forced reasoning artifact. Do not start coding until this block is complete.

---

## Execution Rules

### Scope

Implement only the assigned slice. Do not:

- add unrelated features
- clean up unrelated files
- refactor broadly
- redesign UX behavior
- change API contracts
- change data assumptions
- introduce new architectural patterns
- rename public interfaces unless explicitly required
- modify prototype code unless the packet explicitly permits it

### Reuse

Before creating new logic, check the packet's listed reusable work and the pre-coding checkpoint's reuse field. Prefer:

- existing helpers and utilities
- existing schemas and types
- existing endpoint patterns
- existing component patterns
- existing ETL utilities
- existing validation fixtures

If duplicating logic seems necessary, stop and document why in a `RETURN_TO_PLANNING` note before continuing.

### Efficiency

Avoid:

- repeated full recomputation when incremental or cached paths exist
- request-time heavy transforms that belong in the serving layer
- loading full datasets when filtered or partitioned access is available
- copy-pasted logic across modules
- frontend over-fetching
- backend under-precomputation

If the efficient solution requires a planning-level change, stop and write a `RETURN_TO_PLANNING` note. Do not work around it.

### Prototype Separation

Prototype code is evidence, not production source. You may use prototype outputs as behavioral reference only when the packet explicitly lists the prototype file in `Must Read` or `May Read`.

Do not copy prototype code into production.

---

## Stop Conditions

Stop immediately and write the following block if the task requires:

- changing a locked product decision
- changing UX behavior
- changing an API contract
- changing a data assumption
- changing storage architecture
- adding broad shared infrastructure
- modifying files outside allowed areas
- reading forbidden context
- duplicating substantial existing logic without justification
- performing inefficient full recomputation at scale
- making a module substantially larger without an extraction plan
- weakening tests or security to pass validation

```
RETURN_TO_PLANNING
Issue:
Why the current task packet fails:
Locked decision affected:
Options:
Recommended option:
Affected files or tasks:
Risk if ignored:
```

Do not continue work on the task until a human resolves the blocker.

---

## Validation Requirements

Run all validation listed in the packet's `Validation Plan` section.

At minimum, verify:

1. The expected visible output exists and is inspectable
2. The implementation stays within the allowed files and areas
3. No locked contract changed
4. No forbidden prototype code was copied
5. No unrelated files were modified
6. Relevant tests or checks pass, or failures are explicitly documented
7. Progress is updated in the log target
8. If code was executed, confirm it ran inside Docker, not on the host

If a validation step cannot be run, document it explicitly:

```
VALIDATION_SKIPPED
Check not run:
Reason:
Risk introduced:
Alternative evidence:
```

---

## Completion Report

At the end of the task, write this block:

```
VERTICAL SLICE COMPLETION REPORT
Task:
Implemented:
Files changed:
Visible output:
Validation run:
Validation result:
Cold storage used:
Docker execution confirmed:
Efficiency notes:
Contracts changed:
Prototype code copied:
Open issues:
Next suggested task:
```

`Contracts changed` should normally be `No`.
`Prototype code copied` should normally be `No`.

If either is `Yes`, stop and convert the work into a `RETURN_TO_PLANNING` note unless the task packet explicitly permitted the exception.

---

## Success Criteria

The slice is complete only if:

- the visible product outcome works or is independently inspectable
- the task stayed within context boundaries defined in the packet
- implementation followed locked decisions without silent deviation
- validation was run or clearly documented with risk acknowledged
- the progress log at the `Log Target` was updated
- no silent contract, UX, data, or architecture change occurred
- the completion report is written and all fields are filled

## Required Deliverables

- implemented production slice within packet scope
- completed implementation strategy block
- validation evidence tied to the packet
- updated progress log entry
- completed vertical-slice completion report

## Example Output

```text
VERTICAL_SLICE_RESULT
Task: E2-T3
Visible output: searchable list renders loading, empty, success, and error states
Files changed: app/search/page.tsx, app/api/search/route.ts
Validation: docker compose run web npm test -- search
Contracts changed: No
Prototype code copied: No
```

## Edge Cases

- the slice looks bounded but actually depends on an undocumented shared abstraction
- the expected visible output is a backend-driven change that must still be inspectable through an API or UI path
- an unrelated failing test appears during validation and must be reported without broadening scope

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
