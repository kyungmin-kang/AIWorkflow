# Pre-Execution Gate

Use this file to make pre-execution readiness explicit before execution planning and production execution begin.

## Gate Status Vocabulary

- `not_started`
- `in_progress`
- `blocked`
- `passed`

## Gate Template

### `<GATE-ID>` — `<scope>`

- Date:
- Scope:
- Artifact version set reviewed:
- Linked review IDs:
- Spec Gate Status: `not_started | in_progress | blocked | passed`
- Execution-Plan Gate Status: `not_started | in_progress | blocked | passed`
- Execution Planning Allowed: `yes | no`
- Execution Start Allowed: `yes | no`
- Unresolved blockers: `none | <list>`
- Notes:

## Current Gate

No pre-execution gate recorded yet.
