---
name: data-reality-check
description: Research datasets, acquire small real data, and document actual usability, missingness, edge cases, update logic, access requirements, and licensing. Use during Step 1 before execution planning is locked.
---

# Data Reality Check

## Purpose

Research datasets, acquire small real data, and document actual usability, missingness, edge cases, update logic, access requirements, and licensing. Use during Step 1 before execution planning is locked.

Use this skill to produce bounded, reviewable outputs for the workflow it governs.

Do not use this skill to:

- broaden scope beyond the triggering task
- replace packet or agent instructions with free-form improvisation

## Use This Skill To

- fill `ProjectDescription/dataset_inventory.md`
- fill `ProjectDescription/data_reality_check.md`
- surface data blockers for `ProjectDescription/key_decisions.md`

## Required Inputs

1. `ProjectDescription/product_description.md`
2. current `ProjectDescription/dataset_inventory.md`
3. current `ProjectDescription/data_reality_check.md`
4. the dataset scope named in the task packet

If any input is missing, stop and write:

```text
DATA_REALITY_BLOCKER
Missing input:
Why it matters:
What is needed:
```

## Required Pre-Execution Checkpoint

Before researching or sampling, write:

```text
DATA_REALITY_STRATEGY
Datasets under review:
Product flow they must support:
Expected access method:
Sampling rule expected to apply:
Known licensing or update uncertainties:
Evidence files to update:
```

## Execution Rules

### Dataset Selection

- evaluate datasets against the documented product flow, not against what is easiest to download
- group candidate datasets first by reusable ingestion pattern, then by product theme
- if one dataset is attractive but does not support the primary wedge, document it as out of scope instead of quietly substituting it

### Sampling Protocol

- apply the exact repository sampling rule: full dataset when the original source is `<=100MB`; otherwise `1000 latest + 2000 random historic` when permitted; otherwise `1500 latest + 1500 eldest`; otherwise `3000 latest`
- record the exact sampling method used and why alternative methods were unavailable
- do not clean or mutate the sample while running the reality check

### Reality Scan

- record column presence, missingness, unusable fields, edge cases, update logic, and access constraints as evidence
- treat a present-but-mostly-empty field as unusable unless there is strong evidence otherwise
- call out scale or compute concerns that will matter once full data replaces the sample

### Evidence

- write one `DATA_SOURCE_PROFILE` per dataset
- write one `DATA_SAMPLE_REALITY_REPORT` per sampled dataset
- keep `dataset_inventory.md` and `data_reality_check.md` synchronized rather than splitting contradictory facts across them

## Workflow

1. research candidate datasets and write one `DATA_SOURCE_PROFILE` per source with source type, access method, update frequency, update key, size, and licensing
2. group the candidate set into `INGESTION_GROUP_PLAN` entries by shared base ingestion code and then by product theme
3. choose the sampling path using the repository sampling rule and write `DATA_SAMPLING_DECISION`
4. acquire the full dataset or sample without mutating it
5. run the initial non-destructive checks and write `DATA_SAMPLE_REALITY_REPORT` entries covering missingness, unusable fields, edge cases, and update logic
6. copy any execution-affecting blockers or scale concerns into `ProjectDescription/key_decisions.md`

## Context Boundary Rules

### Must Read

- `ProjectDescription/product_description.md`
- `ProjectDescription/dataset_inventory.md`
- `ProjectDescription/data_reality_check.md`
- task-packet-listed source metadata or dataset references

### May Read

- authoritative source documentation for the named dataset
- directly related access or licensing notes

### Must Not Read

- unrelated implementation modules
- unrelated prototype surfaces
- undocumented substitute datasets

## Check Minimums

- missingness
- key integrity
- timestamp quality
- outliers
- licensing/commercial-use reality

## Guardrails

- do not clean or mutate data at this stage
- do not skip evidence logging
- do not hide scale risks because the sample is small

## Validation Requirements

Before finishing this skill:

1. confirm all required inputs were present before execution
2. confirm the pre-execution checkpoint was written with all required fields filled
3. confirm the named outputs, artifact updates, or review blocks required by this skill were produced
4. confirm any task-specific checks named in this skill or its triggering packet were either run or explicitly documented as skipped

If a validation cannot be completed, write:

```text
DATA_REALITY_CHECK_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Checklist

- every dataset has source, access, update logic, and licensing documented
- the sampling method is recorded explicitly
- unusable fields and compute risks are surfaced

## Completion Report

Write this block at the end of the skill run:

```text
DATA_REALITY_CHECK_COMPLETION_REPORT
Skill: data-reality-check
Primary outcome:
Artifacts produced:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the outcome described by `Data Reality Check` was produced in a bounded, reviewable way
- required artifacts or document updates were actually created
- blocker conditions were escalated explicitly instead of being worked around silently
- the completion report is written and all fields are filled

## Required Deliverables

- updated `ProjectDescription/dataset_inventory.md`
- updated `ProjectDescription/data_reality_check.md`
- explicit blocker or risk entries for `ProjectDescription/key_decisions.md`
- `INGESTION_GROUP_PLAN`
- `DATA_SAMPLING_DECISION`
- one `DATA_SOURCE_PROFILE` per dataset reviewed
- one `DATA_SAMPLE_REALITY_REPORT` per dataset sampled

## Example Output

```text
DATA_REALITY_SUMMARY
Dataset: public filings feed
Access: no key required
Sampling method: 1000 latest + 2000 random historic
Usable fields: filing_date, issuer, form_type
Unusable fields: amendment_reason (92% missing)
Scale risk: full-history recompute would be too expensive for request-time joins
```

## Edge Cases

- the source cannot legally be used for commercial deployment
- the source has no stable update key or timestamp
- the requested sample strategy is infeasible because the source only exposes latest records

## Stop Conditions

- stop and write `DATA_REALITY_BLOCKER` if access, licensing, or update logic remains ambiguous after source review
- stop and write `DATA_REALITY_BLOCKER` if the sampled data cannot support the documented product flow

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
