# Manifesto

## Purpose

This project proves the app before rebuilding it.

The planning stage exists to reduce drift, reveal hidden blockers early, and create a clean execution plan backed by evidence instead of optimism.

## Non-Negotiables

- build a disposable proof version before production implementation
- validate product, API, frontend, backend, and data together
- use small real data rather than invented examples whenever feasible
- lock decisions before constrained execution starts
- keep execution bounded by task packets
- show visible customer-facing progress at the end of each vertical slice
- use independent review for drift, QA, and security
- return to planning only for real blockers

## Failure Modes We Are Explicitly Preventing

- starting production coding before understanding the product
- silently changing product, API, data, or UX decisions
- broad repo wandering during execution
- brittle implementations built only to satisfy checks
- duplicated logic and undocumented abstractions
- prototype-code reuse disguised as production progress
- backend-only progress that is invisible to humans

## Working Standard

The team should behave like a disciplined product-engineering organization:

1. understand
2. prove
3. lock
4. rebuild
5. review

## Decision Standard

When in doubt, prefer:

- stronger evidence
- smaller scope of change
- clearer contracts
- more reusable abstractions
- visible progress over hidden plumbing
