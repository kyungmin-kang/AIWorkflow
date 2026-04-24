# Planning Task Packet

- Task ID: `EXAMPLE-PLAN`
- Step: `PLANNING_PROOF`
- Phase: `examples`
- Title: `Example planning packet`
- Assigned Agent: `.agents/planning/product_planner.md`
- Assigned Skill: `.skills/product-definition/SKILL.md`
- Log Target: `docs/planning/planning_progress.md`

Assigned agent must match `docs/governance/agent_routing_table.md`.

## Goal

`<single bounded planning outcome>`

## Must Read

- `prototype_environment_rules.md`
- `docs/execution/implementation_plan.md#EXAMPLE-PLAN`
- `ProjectDescription/<relevant-doc>.md#<section>`
- `docs/planning/planning_progress.md#<relevant-entry-or-range>`
- `<doc-or-source-path>#<section>`

## Decision Dependencies

- `KD-<id>` — `<decision entry that constrains this planning task>`
- `none` if this task is creating the first relevant decision

## May Read

- closely related research notes
- closely related prototype files
- directly relevant source metadata

## Must Not Read

- unrelated planning outputs
- unrelated product areas
- unrelated prototype surfaces
- the entire repository unless the packet explicitly allows it

## Evidence To Gather

- `<research evidence>`
- `<data evidence>`
- `<prototype evidence>`

## Decision Outputs

- Docs to update:
- Potential entries for `ProjectDescription/key_decisions.md`:
- Planning lock implications:

## Non-Goals

- `<thing this task must not broaden into>`
- `<thing this task must not prematurely implement>`

## Planning Log Instructions

Update `docs/planning/planning_progress.md` with:

- status
- evidence produced
- documents updated
- prototype surface changed
- blocker if any

## Escalation Trigger

If this task reveals a blocker that needs human input or affects future execution assumptions:

- update `ProjectDescription/key_decisions.md`
- reference the affected future tasks or documents
