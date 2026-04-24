---
name: create-agent
description: Create a new agent file or upgrade an existing weak agent definition under `.agents/` to enforcing standard. Use when a governance task needs stronger agent instructions, when repeated-mistake review points to an agent-definition gap, or when an existing agent is too soft to force skeptical, structured behavior. Do not use to write `.skills/`, task packets, or product/planning specs.
---

# Create Agent

## Purpose

Create or upgrade agent-definition files that force behavior through bounded context, named artifacts, explicit escalation, and independently reviewable completion gates.

Use this skill only for files under `.agents/`.

Do not use this skill to:

- write or modify `.skills/` files
- write or modify task packets
- patch product, planning, or execution specs except where routing or governance docs must acknowledge the agent change

## Required Inputs

Before starting, confirm you have all of the following:

1. `agent_path` — exact `.agents/.../*.md` path being created or updated
2. `agent_family` — `planning`, `execution`, `review`, or `governance`
3. `triggering_context` — step, packet type, and owner workflow that will invoke the agent
4. `problem_statement` — why the current agent is weak or what new behavior is needed
5. `required_artifacts` — named outputs or structured blocks the agent must force
6. `stop_conditions` — discoveries that require the agent to halt and escalate
7. `default_skill` — the single preferred routed skill for the agent
8. `default_skills` — the first-look routing list for the agent
9. `routing_impact` — whether `docs/governance/harness_control.yaml` or `docs/governance/agent_skill_routing.md` must change
10. `existing_agent_path` (if updating) — same as `agent_path`, confirmed to exist

If any required input is missing, do not invent it. Write:

```text
CREATE_AGENT_BLOCKER
Missing input:
Why it cannot be derived:
What is needed before proceeding:
```

## Required Pre-Execution Checkpoint

Before writing or editing any file, complete this block in your worklog. Every field must be filled.

```text
CREATE_AGENT_STRATEGY
Agent path:
Agent family:
Creating or updating:
Triggering context:
Problem this agent must solve:
Failure mode without this change:
Current weak sections:
Sections to add or strengthen:
Default skill:
Default skills:
Required artifacts the agent must force:
Stop conditions the agent must force:
Routing/control-plane impact:
Chosen approach:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Execution Rules

### Scope

- use this skill only for `.agents/` work and the routing/governance files that must change with it
- do not use agent creation as a backdoor to rewrite planning, execution, or product specs

### Routing Integrity

- keep `default_skill` and `default_skills` aligned between the agent file, the control plane, and the Markdown mirrors
- treat `default_skills` as first-look routing guidance, not as a prohibition on other relevant runtime skills

### Evidence

- replace reminder-style prose with named artifacts, blocker blocks, and completion gates
- if the requested behavior really belongs in a skill or governance doc, stop and write `CREATE_AGENT_BLOCKER` instead of forcing it into the agent file

## Context Boundary Rules

### Must Read

- the target agent file if updating
- `.agents/agent_index.md`
- `docs/governance/agent_routing_table.md`
- `docs/governance/agent_skill_routing.md`
- `docs/governance/harness_control.yaml`
- `AGENTS.md`
- `bin/check-harness-consistency.sh`

### May Read

- the primary neighboring agents in the same family when aligning schema
- the primary skill paired with the agent when the skill materially shapes the agent behavior
- relevant packet templates when the agent explicitly constrains packet expectations

### Must Not Read

- unrelated implementation modules
- broad product or data docs not needed for the agent contract
- deprecated drafts or historical notes outside the targeted change

### Escape Hatch

If required context falls outside this boundary, stop and write:

```text
CREATE_AGENT_CONTEXT_REQUEST
Needed context:
Why current boundary is insufficient:
Specific file requested:
Risk of proceeding without it:
```

Do not continue until the boundary is explicitly expanded.

## Strong Agent Anatomy

Every agent file written with this skill must contain these sections in order:

1. `## Role`
2. `## Operating Mode`
3. `## Required Inputs`
4. `## Context Boundary`
5. `## Core Responsibilities`
6. `## Required Working Sequence`
7. `## Required Artifacts`
8. `## Must Not Do`
9. `## Stop And Escalate`
10. `## Completion Gate`

Every workflow step must force a named artifact, structured section, or explicit document update. An agent definition is weak if it can be satisfied by a short prose summary instead of producing reviewable outputs.

## Quality Gate

Reject the draft and strengthen it if any of the following are true:

- the role is defined, but the agent is not required to challenge assumptions
- the workflow can be satisfied without named artifacts
- stop conditions do not require a named blocker block
- completion criteria describe effort instead of verifiable outcomes
- prototype shortcuts are allowed to pass as production defaults
- bounded context is implied rather than stated

## Creation Workflow

1. Confirm required inputs; otherwise write `CREATE_AGENT_BLOCKER`
2. Complete `CREATE_AGENT_STRATEGY`
3. Check neighboring agents for overlap and family consistency
4. Draft the agent using the strong-agent anatomy
5. Update routing or control-plane files if the new agent or default-skill list requires it
6. Run `bash bin/check-harness-consistency.sh .`
7. Write the completion report

## Update Workflow

1. Read the existing agent file completely
2. Complete `CREATE_AGENT_STRATEGY`, explicitly naming weak sections
3. Replace reminder-style instructions with required artifacts, named blocker formats, and completion gates
4. Preserve correct family-specific behavior while standardizing the structure
5. Update any routing or governance files touched by the agent change
6. Run `bash bin/check-harness-consistency.sh .`
7. Write the completion report

## Required Deliverables

- created or updated `.agents/.../*.md` file
- updated routing/control-plane files when agent/skill pairings or governance notes changed
- completed `CREATE_AGENT_COMPLETION_REPORT`

## Example Output

```text
CREATE_AGENT_COMPLETION_REPORT
Agent path: .agents/planning/api_architecture_planner.md
Created or updated: updated
Agent family: planning
Triggering context: PLANNING_PROOF planning packet for architecture/API planning
Problem addressed: agent described architecture work but did not force contract-ready outputs
Sections added or changed: Operating Mode, Context Boundary, Required Working Sequence, Required Artifacts, Stop And Escalate, Completion Gate
Routing/control-plane updates: docs/governance/agent_skill_routing.md, docs/governance/harness_control.yaml
Consistency check result: passed
Open issues: none
```

## Edge Cases

- the requested change actually belongs in a skill file, not an agent file
- the agent is already structurally strong and only needs small wording fixes
- the change requires a new agent family or packet template rather than an agent rewrite
- the requested behavior belongs in routing or governance docs instead of the agent definition itself
- the proposed default-skills list is being treated as an exclusivity list rather than a first-look routing list

## Stop Conditions

Stop and write `CREATE_AGENT_BLOCKER` if:

- the requested agent duplicates an existing agent with no meaningful routing difference
- the change would require a new step, new agent family, or packet-template redesign
- the requested artifact belongs in `.skills/` rather than `.agents/`
- routing impact is significant but the required control-plane files are not in scope

```text
CREATE_AGENT_BLOCKER
Issue:
Conflicting file or routing rule:
Why the current request is insufficient:
Options:
Recommended resolution:
Risk if ignored:
```

## Validation Requirements

Before writing the completion report:

1. confirm the target agent file uses the full strong-agent anatomy
2. confirm every workflow step forces named artifacts or explicit document updates
3. confirm each escalation path has a named blocker block
4. confirm `default_skill` and `default_skills` are aligned in `docs/governance/harness_control.yaml` and `docs/governance/agent_skill_routing.md`
5. run `bash bin/check-harness-consistency.sh .` and fix any failures in scope before finishing

## Completion Report

```text
CREATE_AGENT_COMPLETION_REPORT
Agent path:
Created or updated:
Agent family:
Triggering context:
Problem addressed:
Sections added or changed:
Routing/control-plane updates:
Consistency check result:
Open issues:
```

## Success Criteria

The agent work is complete only if:

- the target file uses the full strong-agent anatomy
- each workflow step forces named outputs or document updates
- each escalation path has a named blocker block
- the agent’s behavior is skeptical, bounded, and execution-relevant
- the routing update includes both `default_skill` and `default_skills`
- any required routing/control-plane files were updated
- `bash bin/check-harness-consistency.sh .` passes
- the completion report is written with all fields filled

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
