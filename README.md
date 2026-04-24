# AIWorkflow

Codex-native project harness for building apps with:

- deep proof-building before production coding
- locked decisions before execution
- bounded task packets during execution
- independent review after implementation

The harness is opinionated:

- Step 1 builds a disposable proof version of the app to validate product, API, data, and workflow decisions.
- Step 1.5 hardens those planning outputs through a structured pre-execution review gate.
- Step 2 rebuilds the app cleanly from locked docs, task packets, and reusable skills.
- Step 3 reviews the rebuild with independent agents.

## Repository Layout

- `AGENTS.md`: execution entrypoint and global constitution
- `prototype_environment_rules.md`: Stage 1 baseline rules for prototypes using real data
- `environment_and_execution_rules.md`: strict Stage 2 and Stage 3 operating rules
- `ProjectDescription/`: planning and lock docs produced during Step 1
- `docs/planning/`: planning-proof progress tracking
- `docs/planning/planning_lock_checklist.md`: formal planning lock gate for product flow approval, prototype approval, and zero open decisions
- `docs/execution/`: execution plan, progress log, and inventory files
- `docs/startup/`: step-specific minimal read paths so agents avoid broad startup context
- `docs/review/`: pre-execution gate reviews, post-implementation review logs, and release decisions
- `docs/review/pre_execution_gate.md`: hard stop/go record for spec-gate and execution-plan-gate approval before production execution
- `docs/governance/harness_control.yaml`: machine-readable source of truth for step routing, packet templates, agent families, and log targets
- `docs/governance/handoff_protocol.md`: lock-version and downstream handoff rules after planning changes
- `docs/governance/agent_routing_table.md`: step-by-step agent routing reference
- `docs/governance/agent_skill_routing.md`: each agent's default skills for first-look routing and packet-primary-skill selection
- `docs/governance/repeated_mistakes.md`: recurring governance failures that already crossed the repetition threshold
- `docs/governance/skill_feedback_log.md`: battle-test observations about skill weaknesses before they become repeated failures
- `docs/governance/skill_upgrade_protocol.md`: governed path for converting skill feedback into real skill upgrades
- `.agents/`: role-specific agent instructions
- `.skills/`: reusable Codex skill procedures
- `task_packets/templates/`: bounded packet templates for execution and review
- `bin/`: small harness utility scripts

## Core Flow

1. Fill and evolve the planning docs in `ProjectDescription/`.
2. Use disposable proof-building to validate decisions against small real data.
3. Lock decisions in `key_decisions.md`.
4. Satisfy `docs/planning/planning_lock_checklist.md` so product flow approval, prototype approval, and zero open decisions are recorded.
5. Run the `PLAN_REVIEW_GATE` spec pass and record structured review outputs in `docs/review/pre_execution_review_log.md`.
6. Only after the spec gate passes, build or update the canonical full-lifecycle `docs/execution/implementation_plan.md`.
7. Generate bounded task packets from the plan using the packet template that matches the task `Step`.
8. Run the `PLAN_REVIEW_GATE` execution-plan pass before any production execution starts.
9. Run harness verification and consistency checks.
10. Route the next actionable task with `bin/route-next-task.sh`.
11. Execute or review task by task under `AGENTS.md` and the step-specific rules document.
12. Record planning, execution, and review traces in their respective logs.
13. Run independent post-implementation review and update the release gate.

## Agent Routing

Use `docs/governance/agent_routing_table.md` to decide which agent owns a task.
The authoritative machine-readable source is `docs/governance/harness_control.yaml`.

The harness routes work by both step and task intent:

- `PLANNING_PROOF`: Product Planner, Data Reality Agent, Prototype Builder, API/Architecture Planner, Efficiency Auditor, Execution Planner
- `PLAN_REVIEW_GATE`: Architecture/API Spec Reviewer, Data Spec Reviewer, UX Functionality Spec Reviewer, Efficiency Spec Reviewer, Safety Spec Reviewer, PM Reviewer, Drift Reviewer
- `PRODUCTION_EXECUTION`: Frontend Execution Agent, Backend Execution Agent, API Execution Agent
- `REVIEW_DEPLOYMENT`: Drift Reviewer, QA Reviewer, Security/Deployment Reviewer

This avoids informal agent selection and keeps the handoff between planning, constrained execution, and independent review predictable.

Each task should also carry an explicit `Step` field so routing and scope are machine-checkable instead of inferred from phase names.
Each agent also has a short `default skills` list for routing. That list determines the normal first-look skills and the valid packet `Assigned Skill` values for standard routing, but it does not prohibit agents from using other relevant skills when needed inside the task boundary.

## Utility Scripts

- `bin/verify-harness.sh`: checks required harness files and then runs the consistency checker
- `bin/check-harness-consistency.sh`: validates cross-file consistency, packet requirements, routing references, and log traceability
- `bin/check-plan-review-gate.sh`: validates that pre-execution gate status, required reviews, scores, and blockers are consistent
- `bin/check-release-gate.sh`: validates that any release candidate marked ready or conditionally ready is backed by review evidence
- `bin/check-skill-feedback-loop.sh`: validates the skill feedback docs and ensures every skill exposes the battle-test update hook
- `bin/run-harness-checks.sh`: single-command wrapper that runs the verifier, skill-feedback loop check, pre-execution gate check, and release-gate check
- `bin/route-next-task.sh`: finds the next actionable task and prints a validated handoff block
- `bin/bootstrap-skill-feedback-entry.sh`: prints a ready-to-fill entry template for `docs/governance/skill_feedback_log.md`
- `bin/bootstrap-task-packet.sh`: creates a planning, execution, or review packet from the matching template using `TASK_ID STEP PHASE_DIR AGENT_FILE SKILL_NAME [TITLE]`

## Current Inventory Notes

- The authoritative routable agent inventory lives in `docs/governance/harness_control.yaml`.
- Governance agents currently include:
  - `spec_change_manager`
  - `repeated_mistake_reviewer`
  - `preference_rule_curator`
- Some skills are intentionally helper skills rather than default routed packet skills, such as `progress-update`.
- Every skill now includes a battle-test update hook so real-world failures can be captured in `docs/governance/skill_feedback_log.md` and converted into governed skill upgrades.

## Validation

The harness should stay green under:

- `bash bin/check-harness-consistency.sh .`
- `bash bin/run-harness-checks.sh .`

## Startup Files

Use the startup file that matches the current step:

- `PLANNING_PROOF` → `docs/startup/planning_startup.md`
- `PLAN_REVIEW_GATE` → `docs/startup/plan_review_gate_startup.md`
- `PRODUCTION_EXECUTION` → `docs/startup/execution_startup.md`
- `REVIEW_DEPLOYMENT` → `docs/startup/review_startup.md`

## Important Rule

Prototype code is disposable. The production implementation must be rebuilt from locked decisions and task packets rather than copied from the prototype.
