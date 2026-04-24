# Key Decisions

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

Create this after product understanding and data reality checks are strong enough to expose blockers.

This is the canonical decision memory for this repo.

Every agent must:

- read relevant decision entries before acting
- cite the decision IDs directly in scope
- avoid overriding a decided entry unless the task explicitly reopens that decision

## Status

- Current state: `draft_blockers | awaiting_human_input | rewritten_after_input | locked`

## Decision Log

| Decision ID | Decision | Context | Options considered | Chosen option | Why | What this affects | What must NOT change | Confidence | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `KD-001` | `<short decision statement>` | `<why this decision exists now>` | `<option A>; <option B>` | `<chosen option>` | `<reasoning>` | `<docs/tasks/routes/slices affected>` | `<locked invariants>` | `high | medium | low` | `open | decided | superseded` |

## Decision Entries

### `KD-001`

- Decision:
- Context:
- Options considered:
- Chosen option:
- Why:
- What this affects:
- What must NOT change:
- Confidence:
- Status:
- Human input required:
- Evidence from prototype, research, or data reality check:
- Affected docs:
- Affected prototype areas:
- Likely affected execution tasks:
- Full-scale compute or performance concern:
- Supersedes / superseded by:

## Planning Lock Checklist

Use `docs/planning/planning_lock_checklist.md` as the formal planning lock gate.
Use `docs/review/pre_execution_gate.md` as the hard approval gate between planning and execution.

Do not mark this document `locked` until the planning checklist is complete and open decision count is zero.
Do not treat the locked planning set as execution-ready until the required pre-execution reviewers have passed.

## Decision Memory Rule

Execution and review packets should cite relevant `Decision ID` values explicitly.

If a task, review, or blocker would change a decided entry:

- reopen the decision explicitly
- record the reason
- update downstream packets, logs, or review evidence through the handoff protocol
- do not drift silently

## Final Lock Record

- Planning lock date:
- Locked by:
- Remaining accepted risks:
