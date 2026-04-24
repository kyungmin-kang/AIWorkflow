# Review Gate Rules

This document defines the hard pre-execution review gate that sits between planning and production execution.

## Scope

The `PLAN_REVIEW_GATE` step has two passes:

1. `spec_gate`
2. `execution_plan_gate`

No execution planning is allowed until the `spec_gate` passes.
No production execution is allowed until the `execution_plan_gate` passes.

## Mandatory Review Bundles

Only these bundles are mandatory in the hard gate:

1. product/functionality bundle
2. data reality bundle
3. API/architecture bundle
4. execution-plan bundle

## Reviewer Coverage

### Spec Gate

- `architecture_api_spec_reviewer`
- `data_spec_reviewer`
- `ux_functionality_spec_reviewer`
- `efficiency_spec_reviewer`
- `safety_spec_reviewer`
- `pm_reviewer` using `pm-planning-alignment-review`

### Execution-Plan Gate

- `pm_reviewer` using `pm-execution-readiness-review`
- `drift_reviewer` using `execution-plan-drift-review`

## Required Review Output

Every pre-execution review must produce this structure:

```text
REVIEW OUTPUT
Review layer: Spec Reviewer | PM Reviewer | Drift Reviewer
Artifact bundle:
Component:
Score: X.X / 10
Breakdown:
- correctness: X.X
- completeness: X.X
- clarity: X.X
- efficiency awareness: X.X
- risk visibility: X.X
Verdict: FAIL | CONDITIONAL | PASS
Critical issues (blocking):
- ...
Top 3 issues:
- ...
High ROI fixes:
- ...
Optional improvements:
- ...
Why this matters (non-technical explanation):
- ...
If ignored, what breaks:
- ...
Active challenge statement:
- No blocking issues found after active challenge.
```

## Scoring Rules

- overall score = arithmetic mean of the 5 breakdown scores
- round to 1 decimal place

Verdict thresholds:

- `< 7.0` => `FAIL`
- `7.0 - 8.4` => `CONDITIONAL`
- `>= 8.5` => `PASS`

## Enforcement Rules

### FAIL

- plain-language explanation is required
- reviewer must explain what is missing or wrong
- no execution planning or execution may continue

### CONDITIONAL

- reviewer must identify top 3 issues
- reviewer must explain why they matter
- reviewer must define the minimum fix needed
- re-review is required
- no execution planning or execution may continue

### PASS

- reviewer must still provide either:
  - at least one blocking issue, or
  - `No blocking issues found after active challenge.`

## Plain-Language Rule

Reviewers must explain issues in language a non-programmer can follow.

They must answer:

- why this matters
- if ignored, what breaks

Do not allow jargon-only commentary.

## Hidden Prototype Leakage Rule

Pre-execution reviewers must actively check for:

- sampled-data behavior being treated as full-scale behavior
- prototype shortcuts leaking into production assumptions
- null, missing, or edge cases being omitted
- complexity hidden in later execution tasks

## Gate Threshold

The gate is passed only when:

- all required reviewers are present
- every required score is `>= 8.5`
- every required verdict is `PASS`
- no unresolved blockers remain

## State Authority

`docs/review/pre_execution_gate.md` is the machine-readable-like source of truth for:

- `Spec Gate Status`
- `Execution-Plan Gate Status`
- `Execution Planning Allowed`
- `Execution Start Allowed`

If those states conflict with review evidence, the gate is invalid.
