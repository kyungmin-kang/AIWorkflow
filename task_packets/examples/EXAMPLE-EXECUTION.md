# Execution Task Packet

- Task ID: `EXAMPLE-TASK`
- Step: `PRODUCTION_EXECUTION`
- Phase: `examples`
- Title: `Example execution packet`
- Assigned Agent: `.agents/execution/frontend_execution_agent.md`
- Assigned Skill: `.skills/vertical-slice-implementation/SKILL.md`
- Log Target: `docs/execution/implementation_progress.md`

Assigned agent must match `docs/governance/agent_routing_table.md`.

## Goal

`<single bounded outcome>`

## Must Read

- `environment_and_execution_rules.md`
- `docs/execution/implementation_plan.md#<task-anchor>`
- `docs/execution/implementation_progress.md#<relevant-entry-or-range>`
- `<doc-or-code-path>#<section>`
- `<doc-or-code-path>#<section>`

## Decision Dependencies

- `KD-<id>` — `<decision that must be preserved>`
- `none` if no canonical decision entry applies directly

## May Read

- directly imported files
- nearby tests for the touched module
- nearby types or schemas

## Must Not Read

- unrelated planning documents
- deprecated prototype code
- unrelated modules outside this slice
- the entire repository unless the packet explicitly allows it

## Inputs and Dependencies

- Depends on:
- Required files:
- Required services:

## Non-Goals

- `<thing this task must not broaden into>`
- `<thing this task must not redesign>`

## Pre-Coding Reasoning Checkpoint

- Naive approach:
- Efficient approach:
- Reusable existing code/data/contracts:
- Chosen approach:
- Why this is efficient enough:
- Validation plan:
- Drift/blocker risk:

## Validation Plan

- `<command/check/assertion>`
- `<user-visible scenario>`

## Baseline Validation Bundle

- Visible behavior matches expectation: `<pass | fail | n/a with reason>`
- API contract unchanged: `<pass | fail | n/a with reason>`
- No forbidden files touched: `<pass | fail>`
- No duplicate logic introduced: `<pass | fail | n/a with reason>`
- No unnecessary recomputation introduced: `<pass | fail | n/a with reason>`

## Progress Update Instructions

Update `docs/execution/implementation_progress.md` with:

- step
- phase
- status
- decision dependencies checked
- files changed
- validation result
- baseline validation result
- visible customer-facing progress
- blocker if any
- notes needed for future review packets

## Return-to-Planning Trigger

Stop and create a return-to-planning note if this task requires changing:

- product goal
- UX behavior
- API contract
- data assumption
- storage architecture
- task scope
- major shared abstraction
