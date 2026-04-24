# Planning Task Packet

- Task ID: `P1-T1`
- Step: `PLANNING_PROOF`
- Phase: `phase-2`
- Title: `Build bounded execution plan after spec-gate approval`
- Assigned Agent: `.agents/planning/execution_planner.md`
- Assigned Skill: `.skills/execution-plan-builder/SKILL.md`
- Log Target: `docs/planning/planning_progress.md`

Assigned agent must match `docs/governance/agent_routing_table.md`.

## Goal

`Create or update the bounded execution plan and runnable task packets only after the spec gate has passed.`

## Must Read

- `prototype_environment_rules.md`
- `docs/execution/implementation_plan.md#P1-T1`
- `docs/review/review_gate_rules.md`
- `docs/review/pre_execution_gate.md`
- `docs/review/pre_execution_review_log.md`
- `ProjectDescription/product_description.md`
- `ProjectDescription/frontend_spec.md`
- `ProjectDescription/backend_spec.md`
- `ProjectDescription/backend_api_design_spec.md`
- `ProjectDescription/key_decisions.md`
- `docs/planning/planning_progress.md`

## Decision Dependencies

- `KD-001` — `replace with any actual planning decision that materially shapes execution sequencing`
- `none` if no explicit key-decision entry governs the current execution-plan change

## Decision Dependencies

- `KD-<relevant-locked-decision>` — carry forward decisions that execution packets must preserve without reinterpretation
- `none` only if `ProjectDescription/key_decisions.md` contains no active decision relevant to execution planning

## May Read

- `ProjectDescription/dataset_inventory.md`
- `ProjectDescription/data_reality_check.md`

## Must Not Read

- unrelated prototype surfaces
- unrelated future implementation modules
- unrelated post-implementation review artifacts

## Evidence To Gather

- `Spec Gate Status: passed`
- `Execution Planning Allowed: yes`
- blocking review findings that must be reflected in task packets

## Decision Outputs

- Docs to update:
  - `docs/execution/implementation_plan.md`
  - `task_packets/`
- Potential entries for `ProjectDescription/key_decisions.md`:
  - any new planning blocker exposed by the spec gate
- Planning lock implications:
  - whether the execution plan is ready for the execution-plan gate

## Non-Goals

- building production code
- bypassing the spec gate

## Planning Log Instructions

Update `docs/planning/planning_progress.md` with:

- status
- evidence produced
- documents updated
- decision dependencies checked
- prototype surface changed
- blocker if any

## Escalation Trigger

If the spec gate is not passed or the review outputs still require planning redesign:

- update `ProjectDescription/key_decisions.md`
- do not create runnable production-execution work
