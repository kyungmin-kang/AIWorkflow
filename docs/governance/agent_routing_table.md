# Agent Routing Table

This document defines how tasks map to agents.

Use it to prevent ad hoc agent selection and to keep stage boundaries clean.

This Markdown document is a human-readable mirror of `docs/governance/harness_control.yaml`.

## Routing Principles

- Route by current step first.
- Within a step, route by primary task intent.
- If a task mixes multiple primary intents, split it into separate tasks or task packets.
- Do not use execution agents to redesign planning decisions.
- Do not use review agents to implement fixes.

## Step Routing

| Step | Purpose | Allowed Primary Agents |
| --- | --- | --- |
| `PLANNING_PROOF` | Build evidence, expose blockers early, and lock decisions before production coding | Product Planner, Data Reality Agent, Prototype Builder, API/Architecture Planner, Efficiency Auditor, Execution Planner |
| `PLAN_REVIEW_GATE` | Challenge the locked planning artifacts and execution plan with structured, score-based review before execution can proceed | Architecture/API Spec Reviewer, Data Spec Reviewer, UX Functionality Spec Reviewer, Efficiency Spec Reviewer, Safety Spec Reviewer, PM Reviewer, Drift Reviewer |
| `PRODUCTION_EXECUTION` | Rebuild the app cleanly from locked decisions, bounded task packets, and reusable skills | Frontend Execution Agent, Backend Execution Agent, API Execution Agent |
| `REVIEW_DEPLOYMENT` | Independently check alignment, quality, readiness, and safety | Drift Reviewer, QA Reviewer, Security/Deployment Reviewer |

## Governance Routing

Governance agents are triggered by governance work rather than lifecycle step advancement.

| Governance task | Primary agent | Why |
| --- | --- | --- |
| repeated mistake prevention | `Repeated Mistake Reviewer` | Converts recurring failures into explicit prevention mechanisms across docs, skills, agents, or templates |
| repeated user-correction or durable preference capture | `Preference Rule Curator` | Converts repeated user corrections into explicit harness-level preference rules without overfitting to one-off frustration |
| document-level source-of-truth change | `Spec Change Manager` | Applies minimal source-of-truth patches and re-runs consistency validation before execution continues |

## Task-Intent Routing

| Task intent | Primary agent | Why |
| --- | --- | --- |
| product clarification | `Product Planner` | Owns user, wedge, flows, and non-goals before execution |
| data discovery | `Data Reality Agent` | Owns dataset research, access constraints, update logic, and grouping |
| data validation or sample reality check | `Data Reality Agent` | Owns evidence-backed assessment of field usability and edge cases |
| prototype UI/API/data integration | `Prototype Builder` | Owns disposable proof-building across the user flow |
| backend and API boundary planning | `API/Architecture Planner` | Owns service boundaries, storage assumptions, and contract design |
| efficiency, bottleneck, or duplication review | `Efficiency Auditor` | Owns scale-risk detection before rebuild planning |
| execution planning or task packet creation | `Execution Planner` | Owns phased rebuild plan and bounded task design |
| architecture or API contract review before execution planning | `Architecture/API Spec Reviewer` | Challenges backend boundaries and API contracts before execution planning is allowed |
| data assumption review before execution planning | `Data Spec Reviewer` | Challenges whether the data claims, sample evidence, and update assumptions are actually operational |
| UX functionality or flow review before execution planning | `UX Functionality Spec Reviewer` | Challenges whether the defined flows can support the intended product behavior |
| efficiency-risk review before execution planning | `Efficiency Spec Reviewer` | Challenges scale, over-fetching, unnecessary work, and hidden compute cost before execution planning |
| safety, legal, privacy, or security exposure review before execution planning | `Safety Spec Reviewer` | Challenges data handling, licensing, privacy, and security assumptions in the locked plan |
| PM alignment review of planning outputs | `PM Reviewer` | Challenges whether the locked plan still matches product intent and non-goals |
| PM readiness review of the execution plan and task packets | `PM Reviewer` | Challenges task quality, vertical slices, dependency order, validation clarity, and execution drift risk |
| execution-plan ambiguity and reinterpretation review | `Drift Reviewer` | Challenges whether the execution packets still require new architecture thinking during implementation |
| production frontend implementation | `Frontend Execution Agent` | Owns constrained frontend rebuild slices |
| production backend implementation | `Backend Execution Agent` | Owns constrained backend rebuild slices |
| production API implementation | `API Execution Agent` | Owns constrained API rebuild slices |
| implementation drift review | `Drift Reviewer` | Independently checks alignment with locked plan |
| user-visible QA review | `QA Reviewer` | Independently checks behavior, states, and regressions |
| security, secrets, runtime, or deployment review | `Security/Deployment Reviewer` | Independently checks safety and release readiness |

## Routing Decision Procedure

1. Identify the current step.
2. Identify the task’s primary intent.
3. Select the primary agent from the tables above.
4. Choose the packet template that matches the step.
5. Attach the matching skill in the task packet.
6. If the task crosses step boundaries, stop and split the task.

## Escalation and Edge Cases

### When a task spans planning and execution

Do not let one agent do both.

- Create a planning task first.
- Lock the affected decision.
- Run the `PLAN_REVIEW_GATE` if the change affects execution inputs.
- Then create a separate execution task.

### When a task spans implementation and review

Do not let the implementation agent self-certify.

- Implementation ends with validation and progress update.
- Independent review starts in a separate review packet.

### When a task reveals a contract or product change

Do not reroute directly to an execution agent workaround.

- Use the return-to-planning workflow.
- If the change is document-level, use `@spec_change_manager`.

## Packet Rule

Every task packet should name an assigned agent that matches this routing table.

If the packet’s assigned agent does not match the task intent:

- fix the packet before work starts
- do not proceed under a mismatched agent
