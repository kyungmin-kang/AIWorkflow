---
name: security-deployment-check
description: Review secrets handling, Docker-only execution, dependency discipline, and deployment readiness for a slice or release candidate. Use during Step 3 independent review.
---

# Security Deployment Check

## Purpose

Review secrets handling, Docker-only execution, dependency discipline, and deployment readiness for a slice or release candidate. Use during Step 3 independent review.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Required Inputs

1. current review packet
2. `environment_and_execution_rules.md`
3. runtime or deployment files named in the packet
4. relevant progress or validation evidence

If any input is missing, stop and write:

```text
SECURITY_REVIEW_BLOCKER
Missing input:
Why it matters:
What is needed:
Confidence:
```

## Required Pre-Execution Checkpoint

Before reviewing, write:

```text
SECURITY_REVIEW_PREFLIGHT
Review ID:
Runtime surface under review:
Deployment surface under review:
Decision IDs reviewed:
Highest-risk rules expected:
Evidence available:
```

## Execution Rules

### Scope

- stay within the triggering context for `security-deployment-check` and do not broaden the task silently
- if the work requires a larger planning, routing, or contract change, stop and use this skill's blocker format instead of improvising

### Reuse

- reuse the named inputs and existing artifacts already identified by this skill before creating new structure
- keep outputs reviewable and bounded to the current stage and packet

### Evidence

- produce the named blocks, document updates, or artifacts required by this skill
- do not treat checklist items as complete unless the corresponding written outputs exist

## Workflow

1. read the review packet
2. compare runtime behavior against `environment_and_execution_rules.md`
3. inspect secrets flow, dependency usage, and deployment assumptions
4. flag any stop-condition violations
5. update `docs/review/review_log.md`
6. update `docs/review/release_gate.md`

## Context Boundary Rules

### Must Read

- assigned review packet
- `environment_and_execution_rules.md`
- runtime and deployment files listed in the packet

### May Read

- directly related dependency manifests
- directly related validation evidence

### Must Not Read

- unrelated planning docs
- unrelated implementation modules
- unrelated review entries

## Guardrails

- treat disk-written secrets as a hard failure
- treat host-side execution as a hard failure
- treat undocumented runtime assumptions as review findings
- flag complexity added to runtime or deployment paths without clear benefit

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
SECURITY_DEPLOYMENT_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- hard failures are called out explicitly
- release-gate impact is recorded
- review log and release gate are updated

## Completion Report

Write this block at the end of the skill run:

```text
SECURITY_DEPLOYMENT_CHECK_COMPLETION_REPORT
Skill: security-deployment-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Security Deployment Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- security/deployment findings with explicit rule references
- updated `docs/review/review_log.md`
- updated `docs/review/release_gate.md`

## Example Output

```text
SECURITY_DEPLOYMENT_REVIEW
Rule checked: secrets never written to disk
Finding: no violation observed
Rule checked: Docker-only execution
Finding: host-side script invocation detected in task evidence
Disposition: blocks_release
Confidence: high
```

## Edge Cases

- a rule violation exists only in validation evidence, not in committed code
- dependencies are correct functionally but violate the package-management rules
- deployment readiness is blocked by an undocumented runtime assumption rather than code defects

## Stop Conditions

- stop and write `SECURITY_REVIEW_BLOCKER` if required runtime or deployment evidence is missing
- stop and write `SECURITY_REVIEW_BLOCKER` if the reviewer would need to guess whether a secrets or runtime path is compliant

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
