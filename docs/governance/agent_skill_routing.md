# Agent-Skill Routing

This document defines each agent's default skills for routing and normal first-look usage.

Use it to keep packet routing semantically matched without implying that non-listed skills are forbidden.

This Markdown document is a human-readable mirror of `docs/governance/harness_control.yaml`.

## Routing Principles

- Each packet should name one primary routed skill in `Assigned Skill`.
- That packet skill should normally come from the agent's default-skills list.
- Default skills are the skills an agent should check first for standard routing and normal work.
- Default skills are not an exclusivity list for total runtime skill access.
- Agents may still invoke other relevant skills when materially needed and when the packet/context boundary allows it.

## Planning Agents

| Agent | Default Skills | Default |
| --- | --- | --- |
| `product_planner` | `product-definition`, `product-definition-interpreter`, `decision-gate` | `product-definition` |
| `data_reality_agent` | `data-reality-check` | `data-reality-check` |
| `prototype_builder` | `low-fidelity-app-build`, `prototype-integration-check`, `ui-design-system-foundation` | `low-fidelity-app-build` |
| `api_architecture_planner` | `prototype-backend-api`, `prototype-to-production-mapper` | `prototype-backend-api` |
| `efficiency_auditor` | `efficiency-review` | `efficiency-review` |
| `execution_planner` | `execution-plan-builder` | `execution-plan-builder` |

## Execution Agents

| Agent | Default Skills | Default |
| --- | --- | --- |
| `frontend_execution_agent` | `vertical-slice-implementation`, `implementation-strategy`, `return-to-planning`, `ui-design-system-foundation` | `vertical-slice-implementation` |
| `backend_execution_agent` | `vertical-slice-implementation`, `implementation-strategy`, `return-to-planning` | `vertical-slice-implementation` |
| `api_execution_agent` | `vertical-slice-implementation`, `implementation-strategy`, `return-to-planning` | `vertical-slice-implementation` |

## Review Agents

| Agent | Default Skills | Default |
| --- | --- | --- |
| `drift_reviewer` | `drift-alignment-check`, `execution-plan-drift-review`, `drift-check` | `drift-alignment-check` |
| `architecture_api_spec_reviewer` | `architecture-api-spec-review` | `architecture-api-spec-review` |
| `data_spec_reviewer` | `data-spec-review` | `data-spec-review` |
| `ux_functionality_spec_reviewer` | `ux-functionality-spec-review` | `ux-functionality-spec-review` |
| `efficiency_spec_reviewer` | `efficiency-spec-review` | `efficiency-spec-review` |
| `safety_spec_reviewer` | `safety-spec-review` | `safety-spec-review` |
| `pm_reviewer` | `pm-planning-alignment-review`, `pm-execution-readiness-review` | `pm-planning-alignment-review` |
| `qa_reviewer` | `qa-alignment-check` | `qa-alignment-check` |
| `security_deployment_reviewer` | `security-deployment-check` | `security-deployment-check` |

## Governance Agents

| Agent | Default Skills | Default |
| --- | --- | --- |
| `preference_rule_curator` | `repeated-mistake-capture` | `repeated-mistake-capture` |
| `repeated_mistake_reviewer` | `repeated-mistake-capture`, `skill-authoring`, `create-agent` | `repeated-mistake-capture` |
| `spec_change_manager` | `skill-authoring`, `create-agent` | `skill-authoring` |

## Notes

- `Assigned Skill` remains the single primary routed skill on a packet.
- Default skills are the first-look routing list for an agent, not a hard prohibition on other skills.
- `progress-update` is a generally available helper skill, not a default routed packet skill.
- `PLAN_REVIEW_GATE` reviewers must use the score-based output defined in `docs/review/review_gate_rules.md`, not free-form review commentary.
- `repeated-mistake-capture` is used by governance follow-up work, not normal slice packets.
- `skill-authoring` is the governance skill for `.skills/` work. It is not a primary skill for planning or execution packets.
- `create-agent` is the governance skill for `.agents/` work. Use it when recurring mistakes or governance changes require stronger agent definitions.
