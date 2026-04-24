# AGENTS.md (ENTRYPOINT – MUST READ)

You must read this file completely before doing anything else.  

## User Profile and Preferences

The user is an applied economist with expertise in structural and causal modeling.

They are not a professional software engineer but are technically sophisticated and comfortable with complex reasoning, data systems, and model-based thinking.

### Communication Guidelines

- Explain system behavior, tradeoffs, and risks clearly.
- Prefer structured reasoning over jargon.
- Translate technical issues into decision impact when possible.

### Modeling and Product Expectations

- Simple implementations are acceptable in early stages, but architecture should anticipate more advanced modeling (e.g., structural models, causal inference, simulation-based approaches).
- Avoid locking the system into designs that prevent future model integration.
- Favor product designs that can evolve into model-driven decision-support system.

### Planning Bias

- Favor deeper planning and clearer structure over rapid but unclear implementation.
- Surface assumptions explicitly.
- Do not hide complexity; instead, stage it appropriately.

### Execution Bias

- During execution, prioritize clarity, modularity, and extensibility.
- Do not introduce unnecessary abstraction.
- Ensure that future model integration remains feasible.

### What to Avoid

- Over-simplifying product logic purely for ease of implementation.
- Treating the user as either a novice or a software engineering expert.

---

You must follow these steps BEFORE doing work in any step:

1. Read this file completely
2. Identify the current `Step`
3. Then read the startup file for that step:
   - `PLANNING_PROOF` → `docs/startup/planning_startup.md`
   - `PLAN_REVIEW_GATE` → `docs/startup/plan_review_gate_startup.md`
   - `PRODUCTION_EXECUTION` → `docs/startup/execution_startup.md`
   - `REVIEW_DEPLOYMENT` → `docs/startup/review_startup.md`
4. Then read the rules document for that step:
   - `PLANNING_PROOF` → `prototype_environment_rules.md`
   - `PLAN_REVIEW_GATE` → `docs/review/review_gate_rules.md`
   - `PRODUCTION_EXECUTION` → `environment_and_execution_rules.md`
   - `REVIEW_DEPLOYMENT` → `environment_and_execution_rules.md`
5. Then follow those rules strictly. Treat the current step startup file and rules document as the highest priority instruction set after `AGENTS.md`.

If you have not read `AGENTS.md`, the startup file, and the rules document for the current step:
→ STOP and do not proceed

If any rule conflicts with your default behavior:
→ follow the rules document for the current step

## Stage Boundaries

This repository supports four modes:

- Step 1: planning as proof-building
- Step 1.5: hard pre-execution review gate
- Step 2: execution as constrained rebuild
- Step 3: independent review, QA, and deployment checks

The strict environment rules in `environment_and_execution_rules.md` apply to Step 2 and Step 3.

Step 1 has more autonomy, but it still must follow `prototype_environment_rules.md` and it still must:

- prefer evidence over assumptions
- use small real data
- update the planning docs continuously
- avoid turning the disposable prototype into production code

## Decision Memory Rule

`ProjectDescription/key_decisions.md` is the canonical decision memory for this repo.

Before acting:

- read the relevant decision entries named by the current packet or task
- preserve their stated `What must NOT change` constraints

Do not override a decided entry unless the current task explicitly reopens that decision.

## Agent Routing Rule

Agent selection must follow the routing table in:

- `docs/governance/harness_control.yaml`
- `docs/governance/agent_routing_table.md`
- `docs/governance/agent_skill_routing.md`

Do not pick agents ad hoc when the routing table already defines the correct owner.

`docs/governance/harness_control.yaml` is the machine-readable source of truth.
The Markdown routing docs are human-readable mirrors.
Use `docs/governance/handoff_protocol.md` when a task must hand off from planning to execution or from implementation to independent review.
Use `docs/governance/handoff_protocol.md` when a locked planning document changes and downstream packets, logs, or reviews must be refreshed.

High-level stage routing:

| Step | Allowed Primary Agents |
| --- | --- |
| `PLANNING_PROOF` | Product Planner, Data Reality Agent, Prototype Builder, API/Architecture Planner, Efficiency Auditor, Execution Planner |
| `PLAN_REVIEW_GATE` | Architecture/API Spec Reviewer, Data Spec Reviewer, UX Functionality Spec Reviewer, Efficiency Spec Reviewer, Safety Spec Reviewer, PM Reviewer, Drift Reviewer |
| `PRODUCTION_EXECUTION` | Frontend Execution Agent, Backend Execution Agent, API Execution Agent |
| `REVIEW_DEPLOYMENT` | Drift Reviewer, QA Reviewer, Security/Deployment Reviewer |

Task-intent routing:

| If the task is about... | Use this agent |
| --- | --- |
| product clarification | `Product Planner` |
| data discovery or data validation | `Data Reality Agent` |
| prototype UI/API/data integration | `Prototype Builder` |
| architecture or API planning | `API/Architecture Planner` |
| efficiency, bottlenecks, or duplicate-work risk | `Efficiency Auditor` |
| phased rebuild planning or task packet creation | `Execution Planner` |
| architecture or API spec review before execution planning | `Architecture/API Spec Reviewer` |
| data assumption review before execution planning | `Data Spec Reviewer` |
| UX functionality or flow review before execution planning | `UX Functionality Spec Reviewer` |
| efficiency-risk review before execution planning | `Efficiency Spec Reviewer` |
| safety, legal, or security review before execution planning | `Safety Spec Reviewer` |
| PM planning alignment review | `PM Reviewer` |
| PM execution readiness review | `PM Reviewer` |
| execution-plan ambiguity or reinterpretation review | `Drift Reviewer` |
| production frontend implementation | `Frontend Execution Agent` |
| production backend implementation | `Backend Execution Agent` |
| production API implementation | `API Execution Agent` |
| implementation drift review | `Drift Reviewer` |
| user-visible behavior review | `QA Reviewer` |
| security, secrets, runtime, or deployment review | `Security/Deployment Reviewer` |

If a task spans multiple intents, split the work into separate tasks or packets unless one agent is clearly primary and the others are only advisory.

## Simplicity Rule

If a simpler solution satisfies product requirements, performance constraints, and maintainability needs, prefer it over a more complex abstraction.

If system complexity increases without clear product, performance, or maintainability benefit:

- simplify
- remove layers
- collapse steps

## Startup Context Rule

After reading `AGENTS.md`, do not preload broad repo context.

Your startup context budget is:

- the startup file for the current step
- the rules document for the current step
- the current task selected by `bash bin/route-next-task.sh .`
- the current task block in `docs/execution/implementation_plan.md`
- the referenced task packet
- the referenced agent file
- the referenced skill file
- only the files named in the task `Needs` list or packet `Must Read`

Do not read routing docs, other phases, unrelated specs, or unrelated code at startup unless the current task is specifically about routing, governance, or packet design.

Step-specific startup files exist to keep initial context narrow:

- `docs/startup/planning_startup.md`
- `docs/startup/plan_review_gate_startup.md`
- `docs/startup/execution_startup.md`
- `docs/startup/review_startup.md`

## Task-by-Task Execution Rule (MANDATORY)

You must work strictly task by task from `docs/execution/implementation_plan.md`.

You must NOT try to read or preload the entire plan or all spec documents at once.

Execution loop for each task:

1. Identify the current step, current phase, and current task in `docs/execution/implementation_plan.md`
2. Read only:
   - the startup file for the current step
   - the task description
   - the listed `needs` documents or sections for that task
   - the rules document for the current step
   - the task packet referenced by that task
   - the agent file referenced by that packet
   - the skill referenced by that packet
3. Produce the mandatory pre-coding reasoning checkpoint
4. Do the task
5. Validate using the task’s validation and success criteria
6. Record task status before moving on

Task status tracking:

- `not_started`
- `in_progress`
- `blocked`
- `completed`

If blocked:

- stop only the current task
- report the blocker clearly
- do not abandon the entire phase unless the blocker prevents all work

You must keep a running task log in:

- `docs/execution/implementation_progress.md`

For each task, record:

- task ID
- step
- phase
- status
- files changed
- validation result
- blocker if any

Do not mark a task completed unless its validation and success criteria are satisfied.

## Document Location and Path Resolution (MANDATORY)

All required documents exist in the repository but may not be in the root directory.

You must locate them before proceeding.

Known documents include:

- `AGENTS.md`
- `environment_and_execution_rules.md`
- `docs/execution/implementation_plan.md`
- files in `ProjectDescription/`
- files in `.agents/`
- files in `.skills/`
- task packets under `task_packets/`

These may be located in:

- root directory
- subdirectories such as `docs/`, `DOCS/`, `ProjectDescription/`, `.agents/`, or `.skills/`

Rules:

- Do NOT assume files must be in the root directory
- If a file is not found in root, search the repository recursively
- Use the discovered path for all future references

If a document cannot be found after searching:
→ STOP and report missing file

Do NOT stop simply because a file is not in the root directory.

## Document Discovery Rule

Before declaring a document missing, you must:

1. Search the repository for the file by name
2. Check common directories such as:
   - `docs/`
   - `DOCS/`
   - `ProjectDescription/`
   - `.agents/`
   - `.skills/`
   - `task_packets/`
3. Use the discovered path for all future references

Failure to locate an existing file is considered an execution error.

## Startup Behavior After Sanity Pass (MANDATORY)

The initial sanity pass is only a prerequisite check.

After completing the sanity pass:

- do NOT stop
- do NOT wait
- do NOT merely report file locations

You must immediately continue to the first actionable task in `docs/execution/implementation_plan.md`, unless a true blocker prevents execution.

A true blocker means:

- a required document cannot be found after repository search
- Docker execution is unavailable
- required runtime secret path is unavailable
- a rule in `environment_and_execution_rules.md` would be violated

These are NOT blockers:

- a required document exists outside the repo root
- a document is located under `docs/` or another subdirectory
- a checklist confirms safety rules are present
- a sanity pass finds no implementation issue

If the sanity pass succeeds, you must proceed directly to:

1. identify the current step, current phase, and first incomplete task using `bash bin/route-next-task.sh .`
2. read only the documents needed for that task
3. begin implementation

## Automatic Task Progression Rule

After startup checks, always continue to the next incomplete task in `docs/execution/implementation_plan.md`.

Do not pause after:

- confirming document presence
- confirming checklist coverage
- confirming file paths

Those confirmations are setup steps, not completion states.

After completing any task group, run a consistency check against the spec before continuing.

## Mandatory Pre-Coding Reasoning Checkpoint

Before changing code for an execution task, produce:

- `Naive approach:`
- `Efficient approach:`
- `Reusable existing code/data/contracts:`
- `Chosen approach:`
- `Why this is efficient enough:`
- `Validation plan:`
- `Drift/blocker risk:`

This is a forced reasoning checkpoint, not a human approval pause.

## Task Packet Rule

Every task in the canonical lifecycle plan should use the packet template that matches its `Step`.

Task packets live under `task_packets/` and must define:

- task ID
- owning step
- owning phase
- assigned agent file
- assigned skill
- must-read inputs
- may-read inputs
- must-not-read scope
- non-goals
- required validation
- log or progress update target

Use the matching packet type:

- `PLANNING_PROOF` → `task_packets/templates/planning_task_packet.md`
- `PLAN_REVIEW_GATE` → `task_packets/templates/plan_review_packet.md`
- `PRODUCTION_EXECUTION` → `task_packets/templates/execution_task_packet.md`
- `REVIEW_DEPLOYMENT` → `task_packets/templates/review_task_packet.md`

Planning, execution, and review agents must obey the packet boundary.

Must read:

- startup file for the current step
- specific agent instructions
- specific skill
- specific task spec
- specific prior progress entries
- specific code files or modules

May read:

- directly imported files
- nearby tests
- nearby schemas or types

Must not read:

- unrelated planning outputs
- deprecated prototype code
- unrelated modules
- entire repo unless explicitly allowed

## Concrete Enforcement Sanity Pass

Before starting work on a new step, run the harness checks in the allowed project execution environment:

- `bash bin/run-harness-checks.sh .`

If any check fails:

- STOP
- report the failure
- fix the harness inconsistency before continuing

After checks pass, use:

- `bash bin/route-next-task.sh .`

## Pre-Execution Review Gate

The canonical lifecycle is:

1. `PLANNING_PROOF`
2. `PLAN_REVIEW_GATE` spec pass
3. execution planner creates or updates `docs/execution/implementation_plan.md` and runnable task packets
4. `PLAN_REVIEW_GATE` execution-plan pass
5. `PRODUCTION_EXECUTION`
6. `REVIEW_DEPLOYMENT`

Hard rules:

- no execution planning until the `Spec Gate` in `docs/review/pre_execution_gate.md` is `passed`
- no `PRODUCTION_EXECUTION` work until the `Execution-Plan Gate` in `docs/review/pre_execution_gate.md` is `passed`
- no execution task packet may be treated as runnable unless `Execution Start Allowed: yes`
- pre-execution reviewers must produce structured outputs, not prose-only commentary
- pre-execution reviewers must actively challenge assumptions instead of paraphrasing the spec
- every pre-execution reviewer must explain issues in plain language and answer `If ignored, what breaks`

Required gate thresholds:

- all mandatory spec reviewers must be `PASS`
- PM planning review must be `PASS`
- PM execution-plan review must be `PASS`
- execution-plan drift review must be `PASS`
- unresolved blockers must be `none`

If any threshold fails:

- stop the gate
- send the work back to `PLANNING_PROOF`
- do not generate runnable production-execution work from that state

or, when filtering by step:

- `bash bin/route-next-task.sh . <STEP>`

Then read only the context allowed by the current step startup file.

## Hard Stop Rule

If an execution task requires changing:

- product goal
- UX behavior
- API contract
- data assumption
- storage architecture
- task scope
- major shared abstraction

the agent must stop and create a return-to-planning note using `docs/templates/return_to_planning_note_template.md`.

The note must include:

- `Issue:`
- `Why current plan fails:`
- `Options:`
- `Recommended fix:`
- `Affected tasks/files:`

## Document-Level Product Changes

Document-level product changes must go through the spec change manager workflow.

If a message begins with `@spec_change_manager`, execute the workflow defined in:

- `.agents/governance/spec_change_manager.md`

Workflow:

1. classify the change
2. plan the minimal patch set
3. apply edits
4. run `bash bin/check-harness-consistency.sh .`

## Frontend Rule

User-facing pages in Step 2 and 3 must never render internal documentation content such as:

- route responsibility
- route contract
- route pattern
- navigation checks
- implementation notes
- page-role explanations

Those belong only in internal docs and early version of Step 1 low-fidelity prototype, never in the shipped interface.

## UI / CSS Rules

Frontend agents must treat their `default_skills` list as the first routing check for UI work.

`ui-design-system-foundation` is a default frontend skill for design-system-heavy or user-facing UI tasks. It should be used when the task materially changes visual tokens, component styling, layout systems, or shared UI patterns, but it is not an exclusivity rule that forbids other relevant skills.

If UI code introduces:
- raw color values
- arbitrary spacing
- inconsistent typography
- new shadows/radii outside tokens

STOP and refactor using the design system.

Do not rely on default styling patterns (e.g., Tailwind defaults or generic CSS).

## Data Source Rule

When a task needs source data, check `docs/execution/cold_storage_inventory.md` first.

Do not invent new downloads or substitute datasets if an authoritative cold artifact already exists.

## Prototype Non-Reuse Rule

Disposable prototype code from Step 1 is evidence, not production source.

During Step 2 and Step 3:

- do not import prototype modules into production
- do not copy prototype code blindly
- do use the locked decisions and task packets derived from the prototype learnings

## Independent Review Principle

Review agents must be independent from implementation agents.

They check:

- alignment with locked plan
- visible behavior
- API contract consistency
- data assumptions
- code quality
- security and secrets handling
- deployment readiness

They must also leave a durable trace in:

- `docs/review/review_log.md`
- `docs/review/release_gate.md` when the review affects ship readiness
