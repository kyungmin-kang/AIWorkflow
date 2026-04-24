# Data Discovery and Reality Check

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

This document combines:

- source research
- sample acquisition notes
- early data reality checks on small real data

Do not modify the sampled data in this stage. This stage is for seeing reality clearly.

## Evidence Log

Record the exact artifact or API response used for each dataset check.

| Dataset ID | Evidence Source | Date Checked | Scope Checked | Notes |
| --- | --- | --- | --- | --- |
| `<dataset-id>` | `<url/file/api>` | `<yyyy-mm-dd>` | `<full metadata/sample>` | `<notes>` |

## Reality Check Checklist

For each dataset, inspect at minimum:

- missingness percentage by field
- field presence vs practical usability
- obvious outliers
- null patterns tied to source logic
- duplicated keys
- timestamp quality
- categorical explosion
- legal or access mismatch discovered during actual download

## Findings Template

### `<dataset-id>`

#### Sample Scope

- Full dataset or sample:
- Sampling method used:
- Sample size:
- Sample date window:

#### Reality Findings

| Field | Present? | Missing % | Usable? | Outliers / Edge Cases | Notes |
| --- | --- | --- | --- | --- | --- |
| `<field>` | `yes/no` | `<percent>` | `yes/no/maybe` | `<issues>` | `<notes>` |

#### Record-Level Edge Cases

- `<edge case>`

#### Business / Product Implications

- `<implication>`

#### Backend / API Implications

- `<implication>`

#### Needs Decision?

- `yes/no`
- If yes, copy the issue into `ProjectDescription/key_decisions.md`

## Cross-Dataset Reality Summary

- Reusable fields across datasets:
- Fields too sparse to rely on:
- Unexpected normalization needs:
- Unexpected identifier issues:
- Compute hotspots likely at full scale:

## Prototype Readiness

- Datasets ready for disposable proof-building:
- Datasets blocked:
- Datasets risky but usable:
