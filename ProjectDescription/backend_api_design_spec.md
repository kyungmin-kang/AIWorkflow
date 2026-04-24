# Backend API Design Spec

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

Lock this after prototype integration proves the boundary is workable.

## API Principles

- stable response shapes
- explicit error states
- minimal over-fetching
- no hidden data reshaping outside defined contracts

## Endpoint Template

### `<METHOD> <route>`

- Purpose:
- Consumer:
- Auth requirement:
- Inputs:
- Query parameters:
- Request body:
- Response shape:
- Error responses:
- Pagination or streaming behavior:
- Caching behavior:
- Rate or cost concerns:
- Data dependencies:

## Shared Contract Rules

- canonical IDs:
- timestamp format:
- pagination format:
- nullability rules:
- sorting rules:
- filtering rules:

## Contract Drift Guardrails

Execution agents must not:

- add fields without spec update
- rename fields silently
- change pagination behavior silently
- change nullability rules silently

## Prototype Validation Notes

Use this section to record what the disposable API proved:

- boundary decisions confirmed:
- contracts rejected:
- data mismatches discovered:
- frontend integration lessons:
