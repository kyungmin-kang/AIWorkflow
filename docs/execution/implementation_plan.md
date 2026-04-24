# Implementation Plan

This is the canonical full-lifecycle task plan for:

- `PLANNING_PROOF`
- `PLAN_REVIEW_GATE`
- `PRODUCTION_EXECUTION`
- `REVIEW_DEPLOYMENT`

It lives under `docs/execution/` because task operations, packet references, and progress tracking converge here, but it is not limited to Step 2.

Step 2 remains the strictest operating mode because `environment_and_execution_rules.md` applies there in full.

Rules:

- classify every task with an explicit `Step`
- break work into phases
- break phases into bounded tasks
- every task must reference a task packet
- every task must declare narrow `needs`
- every task must include validation and success criteria
- every task should contribute to visible product progress when possible

Do not preload the whole document during implementation or review. Read only the current task and its listed `needs`.

## Status Vocabulary

- `not_started`
- `in_progress`
- `blocked`
- `completed`

## Phase Template

## Phase `<number>` — `<name>`

### Task `<TASK-ID>` — `<title>`

- Step: `PLANNING_PROOF | PRODUCTION_EXECUTION | REVIEW_DEPLOYMENT`
- Status: `not_started`
- Packet: `task_packets/<phase>/<TASK-ID>-<slug>.md`
- Description:
  - `<what this task must achieve>`
- Needs:
  - `<path>#<section>`
  - `<path>#<section>`
- Depends on:
  - `<TASK-ID>` or `none`
- Test scenario:
  - `<real scenario to exercise>`
- Validation:
  - `<checks, commands, assertions, or review steps>`
- Success criteria:
  - `<observable done condition>`

## Step Meanings

- `PLANNING_PROOF`: proof-building, research, prototype validation, blocker discovery, and planning lock work
- `PLAN_REVIEW_GATE`: hard review gate for locked planning artifacts and the bounded execution plan before production execution is allowed
- `PRODUCTION_EXECUTION`: constrained rebuild from locked decisions and bounded task packets
- `REVIEW_DEPLOYMENT`: independent review, QA, readiness checks, and release decisions

## Phase 0 — Planning Lock Handoff

### Task `P0-T1` — Confirm planning lock and execution inputs

- Step: `PLANNING_PROOF`
- Status: `not_started`
- Packet: `task_packets/phase-0/P0-T1-confirm-planning-lock-and-execution-inputs.md`
- Description:
  - Confirm that planning lock is complete and execution inputs are internally consistent before production rebuild begins.
- Needs:
  - `docs/planning/planning_lock_checklist.md`
  - `ProjectDescription/product_description.md`
  - `ProjectDescription/frontend_spec.md`
  - `ProjectDescription/backend_spec.md`
  - `ProjectDescription/backend_api_design_spec.md`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `none`
- Test scenario:
  - Review the locked planning docs and verify they define a coherent rebuild target with no open blocker tagged as undecided.
- Validation:
  - Confirm all required docs exist.
  - Confirm `docs/planning/planning_lock_checklist.md` is complete.
  - Confirm unresolved blockers are either decided or explicitly accepted risks.
- Success criteria:
  - The planning set is ready to enter the hard pre-execution spec gate without hidden blocker drift.

## Phase 1 — Pre-Execution Spec Gate

### Task `G0-T1` — Review architecture and API contracts before execution planning

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T1-review-architecture-and-api-contracts.md`
- Description:
  - Challenge the backend and API planning artifacts and produce a structured gate review that either blocks or allows execution planning to proceed.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `ProjectDescription/backend_spec.md`
  - `ProjectDescription/backend_api_design_spec.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the current API boundaries and backend assumptions can serve the intended product behavior without hidden redesign during execution.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure with score, breakdown, verdict, plain-language explanation, and `If ignored, what breaks`.
  - Update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - Architecture/API review result is explicit, enforceable, and suitable for gate aggregation.

### Task `G0-T2` — Review data assumptions before execution planning

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T2-review-data-assumptions.md`
- Description:
  - Challenge whether the data evidence, sample behavior, and update assumptions are strong enough to support execution planning.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `ProjectDescription/dataset_inventory.md`
  - `ProjectDescription/data_reality_check.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the sampled data behavior, access assumptions, and update logic are realistic enough for the rebuild plan.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - Data review clearly states whether execution planning can proceed without hidden data surprises.

### Task `G0-T3` — Review UX functionality and product flow before execution planning

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T3-review-ux-functionality-and-product-flow.md`
- Description:
  - Challenge whether the functionality and product flows are complete enough to survive execution without reinterpretation.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `ProjectDescription/product_description.md`
  - `ProjectDescription/frontend_spec.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the defined flows, states, and non-goals support the intended product behavior without hidden scope drift.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - UX/functionality review makes the scope and flow risks explicit before execution planning.

### Task `G0-T4` — Review efficiency risks before execution planning

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T4-review-efficiency-risks.md`
- Description:
  - Challenge whether the current planning set hides performance, compute, ETL, or over-fetching risks that should block execution planning.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `ProjectDescription/dataset_inventory.md`
  - `ProjectDescription/data_reality_check.md`
  - `ProjectDescription/backend_spec.md`
  - `ProjectDescription/backend_api_design_spec.md`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the locked plan has realistic cost, scale, and compute assumptions beyond the disposable prototype sample.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - Efficiency review exposes hidden cost and bottleneck risks before execution planning starts.

### Task `G0-T5` — Review safety and legal risks before execution planning

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T5-review-safety-and-legal-risks.md`
- Description:
  - Challenge whether the locked plan contains unresolved legal, security, privacy, or data-handling assumptions that should block execution planning.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `prototype_environment_rules.md`
  - `ProjectDescription/dataset_inventory.md`
  - `ProjectDescription/data_reality_check.md`
  - `ProjectDescription/product_description.md`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the planned product and data path can proceed without hidden data, copyright, privacy, or secrets-handling risk.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - Safety review makes the stop/go decision explicit before execution planning starts.

### Task `G0-T6` — Review planning alignment from a PM perspective

- Step: `PLAN_REVIEW_GATE`
- Status: `not_started`
- Packet: `task_packets/phase-1/G0-T6-review-planning-alignment.md`
- Description:
  - Challenge whether the locked planning set still matches product intent, preserves flows, controls scope, and respects non-goals.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `ProjectDescription/product_description.md`
  - `ProjectDescription/frontend_spec.md`
  - `ProjectDescription/backend_spec.md`
  - `ProjectDescription/backend_api_design_spec.md`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `P0-T1`
- Test scenario:
  - Review whether the planning set is coherent as a product plan rather than just as technical notes.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - PM planning review clearly states whether execution planning is allowed.

## Phase 2 — Execution Plan Construction

### Task `P1-T1` — Build bounded execution plan after spec-gate approval

- Step: `PLANNING_PROOF`
- Status: `blocked`
- Packet: `task_packets/phase-2/P1-T1-build-bounded-execution-plan-after-spec-gate-approval.md`
- Description:
  - Create or update the bounded execution plan and runnable task packets only after the spec gate has passed.
- Needs:
  - `docs/review/pre_execution_gate.md`
  - `docs/review/pre_execution_review_log.md`
  - `docs/review/review_gate_rules.md`
  - `ProjectDescription/product_description.md`
  - `ProjectDescription/frontend_spec.md`
  - `ProjectDescription/backend_spec.md`
  - `ProjectDescription/backend_api_design_spec.md`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `G0-T1`
  - `G0-T2`
  - `G0-T3`
  - `G0-T4`
  - `G0-T5`
  - `G0-T6`
- Test scenario:
  - Use the passed spec-gate review outputs to build an execution plan that minimizes drift and keeps tasks vertically sliced and bounded.
- Validation:
  - Confirm `Spec Gate Status: passed`.
  - Confirm `Execution Planning Allowed: yes`.
  - Confirm the updated plan and packets remain bounded and route-valid.
- Success criteria:
  - The execution plan is ready for the execution-plan gate and does not require hidden redesign during implementation.

## Phase 3 — Execution-Plan Gate

### Task `G1-T1` — Review execution readiness from a PM perspective

- Step: `PLAN_REVIEW_GATE`
- Status: `blocked`
- Packet: `task_packets/phase-3/G1-T1-review-execution-readiness.md`
- Description:
  - Challenge the bounded execution plan and task packets for task quality, vertical slices, dependency order, validation clarity, and drift risk.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `docs/execution/implementation_plan.md`
  - `task_packets/`
- Depends on:
  - `P1-T1`
- Test scenario:
  - Review whether the execution plan can be followed slice by slice without reopening product or architecture debates.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - PM execution-plan review explicitly states whether production execution is allowed.

### Task `G1-T2` — Review execution-plan drift risk before production execution

- Step: `PLAN_REVIEW_GATE`
- Status: `blocked`
- Packet: `task_packets/phase-3/G1-T2-review-execution-plan-drift-risk.md`
- Description:
  - Challenge whether the execution plan or packets still require reinterpretation, ambiguous contracts, or open architectural thinking.
- Needs:
  - `docs/review/review_gate_rules.md`
  - `docs/review/pre_execution_gate.md`
  - `docs/execution/implementation_plan.md`
  - `task_packets/`
  - `ProjectDescription/key_decisions.md`
- Depends on:
  - `P1-T1`
- Test scenario:
  - Review whether an execution agent can follow the task packets by reading only the packet, listed needs, agent, and skill without broad repo exploration.
- Validation:
  - Produce the required `REVIEW OUTPUT` structure and update `docs/review/pre_execution_review_log.md`.
- Success criteria:
  - Drift review clearly states whether production execution can start without fresh architecture thinking.

## Phase `<number>` — `<replace-with-phase-name>`

### Task `<TASK-ID>` — `<replace-with-task-title>`

- Step: `<PLANNING_PROOF | PRODUCTION_EXECUTION | REVIEW_DEPLOYMENT>`
- Status: `not_started`
- Packet: `task_packets/<phase>/<TASK-ID>-<slug>.md`
- Description:
  - `<replace>`
- Needs:
  - `<replace>`
- Depends on:
  - `<replace>`
- Test scenario:
  - `<replace>`
- Validation:
  - `<replace>`
- Success criteria:
  - `<replace>`
