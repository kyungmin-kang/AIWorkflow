---
name: decision-gate
description: Convert prototype findings into explicit blocker decisions with options, recommendations, and human-input gates. Use when building and rewriting ProjectDescription/key_decisions.md before planning lock.
---

# Decision Gate

## Purpose

Convert prototype findings into explicit blocker decisions with options, recommendations, and human-input gates. Use when building and rewriting ProjectDescription/key_decisions.md before planning lock.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current `ProjectDescription/key_decisions.md`
2. blocker evidence from product, data, API, backend, or integration work
3. affected task or doc list
4. any human feedback already received

If any input is missing, stop and write:

```text
DECISION_GATE_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before rewriting the decision doc, write:

```text
DECISION_GATE_STRATEGY
Blockers being processed:
Which need human input:
Smallest decisions that unlock progress:
Docs or tasks affected:
Recommendation style to use:
Confidence:
```

## Execution Rules

### Blocker Quality

- reduce each blocker to one decision that actually unlocks progress
- keep separate issues separate unless they truly share one root cause
- do not hide uncertainty inside recommendation text; state it explicitly

### Human Input Gate

- mark human-input-required decisions clearly and keep them out of “resolved” status until the feedback is incorporated
- for each human-input-required blocker, provide exactly two coherent options plus one recommendation
- explain what downstream tasks or documents change under each option

### Evidence

- write one `DECISION_GATE_ENTRY` per blocker
- write `DECISION_GATE_REWRITE_SUMMARY` after incorporating human feedback
- keep status values explicit: `open`, `awaiting_input`, `resolved`, or `deferred`

## Workflow

1. gather blockers from product, data, API, backend, and prototype integration
2. reduce each blocker to one clear issue statement and write `DECISION_GATE_ENTRY`
3. present two options with tradeoffs and name downstream impact for each
4. recommend one option and state why it is the smallest coherent fix
5. flag which decisions require human input using explicit status
6. after feedback, rewrite the document and write `DECISION_GATE_REWRITE_SUMMARY`

## Context Boundary Rules

### Must Read

- current `ProjectDescription/key_decisions.md`
- blocker evidence directly tied to the issue
- affected planning docs

### May Read

- directly related planning progress entries
- directly related prototype evidence

### Must Not Read

- unrelated implementation modules
- unrelated review artifacts
- blockers from unrelated product areas

## Guardrails

- do not bury blockers in narrative
- do not proceed to planning lock with unresolved contract ambiguity

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
DECISION_GATE_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- each blocker has two options and one recommendation
- human-input-required decisions are explicit
- the rewritten decision doc reflects the latest feedback

## Completion Report

Write this block at the end of the skill run:

```text
DECISION_GATE_COMPLETION_REPORT
Skill: decision-gate
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Decision Gate` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `ProjectDescription/key_decisions.md`
- one explicit issue statement per blocker
- two options plus one recommendation per human-input decision
- one `DECISION_GATE_ENTRY` per blocker
- `DECISION_GATE_REWRITE_SUMMARY` after feedback is incorporated

## Example Output

```text
DECISION_GATE_ENTRY
Decision: use append-only ingest keyed by source sequence
Context: sampled source lacks reliable update timestamp
Options considered: append-only ingest keyed by source sequence; periodic full refresh with smaller history
Chosen option: append-only ingest keyed by source sequence
Why: preserves incremental processing without guesswork
What this affects: dataset_inventory.md, backend_spec.md
What must NOT change: execution must not assume timestamp-based incremental sync
Confidence: medium
Human input required: yes
Status: open
```

## Edge Cases

- multiple blockers collapse into the same root decision and should be merged
- a blocker is really a review finding, not a planning-gate decision
- the human rejected both suggested options and the document must be rewritten cleanly

## Stop Conditions

- stop and write `DECISION_GATE_BLOCKER` if a blocker cannot be reduced to a concrete issue and options
- stop and write `DECISION_GATE_BLOCKER` if planning lock would proceed with unresolved contract ambiguity

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
