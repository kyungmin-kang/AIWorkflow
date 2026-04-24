# Handoff Protocol

This document defines how locked planning documents hand off into execution and review.

## Lock Metadata

Execution-driving planning docs must include:

- `Status`
- `locked_at`
- `lock_version`
- `lock_basis`

## When To Increment `lock_version`

Increment `lock_version` when a change affects:

- product behavior
- user-visible states
- API contract
- data assumptions
- storage architecture
- execution task scope

Do not increment it for copy edits that do not change implementation meaning.

## `lock_basis`

Use `lock_basis` to record why the current version is trustworthy, for example:

- prototype approved
- data reality check completed
- blocker review rewritten after human input
- spec change manager patch

## Downstream Updates Required After A Lock Change

If a locked planning doc changes:

1. update the changed document metadata
2. run `bash bin/check-harness-consistency.sh .`
3. identify affected task packets
4. update `docs/review/release_gate.md` if release-readiness assumptions changed
5. note follow-up packet changes in the relevant progress or review log

## Reviewer Rule

Reviewers must record the locked doc versions they used in `docs/review/review_log.md`.

If the versions reviewed are stale relative to the current locked docs:

- the review is informational only
- it must not be treated as final release evidence
