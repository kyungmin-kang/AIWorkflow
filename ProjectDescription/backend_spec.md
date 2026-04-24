# Backend Spec

## Lock Metadata

- Status: `draft | locked`
- locked_at:
- lock_version:
- lock_basis:

This document describes the production backend that will be rebuilt after planning lock.

## Responsibilities

- ingestion responsibilities:
- transformation responsibilities:
- storage responsibilities:
- read path responsibilities:
- background processing responsibilities:

## Data Lifecycle

For each pipeline or dataset, specify:

- update check mechanism
- no-op condition
- incremental logic
- rebuild logic
- cold storage path
- warm storage policy

## Storage Model

- canonical identifiers:
- source-of-truth tables or collections:
- derived tables or materializations:
- caching strategy:
- retention rules:

## Processing Model

- synchronous operations:
- asynchronous operations:
- heavy compute candidates:
- expected bottlenecks at full scale:
- fallback or batching strategy:

## Service Boundaries

- boundary between ingestion and serving:
- boundary between transformation and API shaping:
- shared utilities permitted:
- shared utilities forbidden:

## Operational Constraints

- Docker execution assumptions:
- `uv` assumptions:
- secrets retrieval path:
- allowed external APIs:

## Drift Guardrails

Execution agents must not silently change:

- update logic
- storage layout
- identifier strategy
- incremental strategy
- data freshness assumptions

Changes require a return-to-planning note.
