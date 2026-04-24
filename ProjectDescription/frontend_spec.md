# Frontend Spec

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

This spec is locked after prototype approval and before constrained execution.

## Product Surface

- App shell:
- Navigation model:
- Primary screens:
- Primary user actions:

## Screen Specifications

### `<screen-name>`

- User goal:
- Required inputs:
- Required outputs:
- Loading state:
- Empty state:
- Error state:
- Success state:
- Progress visibility:
- Accessibility notes:

## Interaction Rules

- Which actions must be instant?
- Which actions can be asynchronous?
- Which actions require optimistic vs confirmed updates?

## Visible Progress Requirement

Each vertical slice must deliver at least one customer-visible improvement. Record the visible improvement target for every screen or flow affected by the slice.

## Design Constraints

- Components or patterns to reuse:
- Components or patterns explicitly forbidden:
- Responsive rules:
- Copy tone rules:

## Drift Guardrails

Execution agents must not change:

- navigation structure
- screen responsibilities
- field labels
- user-visible states

unless the task packet explicitly allows it or a return-to-planning note is approved.
