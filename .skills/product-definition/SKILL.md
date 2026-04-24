---
name: product-definition
description: Turn a vague product idea into a locked product description for disposable proof-building. Use when defining the user, wedge, flows, non-goals, and prototype approval criteria before production execution starts.
---

# Product Definition

## Purpose

Turn a vague product idea into a locked product description for disposable proof-building. Use when defining the user, wedge, flows, non-goals, and prototype approval criteria before production execution starts.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Use This Skill To

- draft `ProjectDescription/product_description.md`
- tighten the user, problem, and wedge
- define prototype approval criteria
- rewrite the product description after prototype approval

## Required Inputs

1. `ProjectDescription/one_page_brief.md`
2. current `ProjectDescription/product_description.md`
3. current product intent from the task packet
4. any existing blocker notes in `ProjectDescription/key_decisions.md`

If any input is missing, stop and write:

```text
PRODUCT_DEFINITION_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before editing the document, write:

```text
PRODUCT_DEFINITION_STRATEGY
Primary user hypothesis:
Core job to be done:
Narrowest wedge to test:
Top non-goals to lock:
Prototype approval evidence needed:
Known ambiguity from current docs:
```

## Execution Rules

### Product Framing

- define one primary user and one primary job to be done before expanding to secondary use cases
- keep the wedge narrow enough that the low-fidelity proof can exercise the full primary flow
- convert attractive side ideas into explicit non-goals unless they are required for the first proof

### Flow Lock

- make the primary flow concrete as ordered user-visible states, not vague aspirations
- name the visible success state, empty state, error state, and blocked state when they matter to the proof
- if the flow depends on data or API behavior that is not yet validated, mark it as an assumption instead of writing it as settled fact

### Approval Gate

- define prototype approval in evidence terms: what must be visible, what seams must work, and what uncertainty can remain
- do not let “looks plausible” count as approval; approval must name the exact proof evidence required

### Evidence

- produce named summary blocks and explicit document updates
- do not treat product framing as complete unless the wedge, primary flow, non-goals, and prototype approval gate are all written explicitly

## Workflow

1. read `ProjectDescription/one_page_brief.md` and extract the primary user, job, trigger, and visible outcome into `PRODUCT_FLOW_LOCK`
2. draft or update `ProjectDescription/product_description.md` with one narrow wedge, one primary flow, and explicit assumptions
3. write `NON_GOAL_LOCK` listing what must not expand during proof-building or execution
4. write `PROTOTYPE_APPROVAL_GATE` listing the minimum evidence required before the flow can be considered validated
5. after prototype approval, rewrite the document so the final intended product is clear without losing the locked non-goals or validated flow

## Context Boundary Rules

### Must Read

- `ProjectDescription/one_page_brief.md`
- `ProjectDescription/product_description.md`
- `ProjectDescription/manifesto.md`
- any task-packet-listed product context

### May Read

- `ProjectDescription/key_decisions.md`
- prototype feedback notes directly tied to the current flow

### Must Not Read

- unrelated implementation modules
- unrelated review logs
- prototype code outside the flow being defined

## Guardrails

- do not start production implementation
- do not let dataset convenience redefine product goals silently
- do not leave flows ambiguous

## Output

- updated product description with explicit flows, states, and non-goals

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
PRODUCT_DEFINITION_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- the primary user and trigger are explicit
- the wedge is narrow enough to prototype
- prototype approval criteria are written
- non-goals are concrete enough to constrain execution

## Completion Report

Write this block at the end of the skill run:

```text
PRODUCT_DEFINITION_COMPLETION_REPORT
Skill: product-definition
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Product Definition` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `ProjectDescription/product_description.md`
- any unresolved product blockers copied into `ProjectDescription/key_decisions.md`
- a short written statement of prototype approval criteria
- `PRODUCT_FLOW_LOCK`
- `NON_GOAL_LOCK`
- `PROTOTYPE_APPROVAL_GATE`

## Example Output

```text
PRODUCT_DEFINITION_SUMMARY
Primary user: operations manager at a small team
Core wedge: daily anomaly triage for one feed
Prototype approval criteria:
- primary flow can be completed in under 3 screens
- sampled data supports the top 3 visible states
Escalated blocker: data freshness expectation still undecided
```

## Edge Cases

- the product wedge is attractive but too broad to prototype in one disposable flow
- data reality invalidates the originally requested user flow
- prototype feedback requests a product-goal change instead of a UX refinement

## Stop Conditions

- stop and write `PRODUCT_DEFINITION_BLOCKER` if the primary user, wedge, or approval gate cannot be made explicit from the current brief
- stop and write `PRODUCT_DEFINITION_BLOCKER` if dataset limits would force a materially different product than the documented goal

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
