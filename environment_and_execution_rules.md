# Environment and Execution Rules (STRICT)

This document defines non-negotiable rules for development and execution.

These rules override all other instructions during Stage 2 and Stage 3.

## 1. Execution Environment

- ALL code must run inside Docker containers.
- NEVER run Python, Node, or scripts directly on the host.
- NEVER install packages globally or outside the container.

If something fails:
→ Fix Dockerfile or container configuration.

## 2. Package Management

- Python dependencies are managed ONLY via `uv`.
- Do NOT use `pip` directly.
- Do NOT install packages manually.

All dependencies must be declared in project configuration.

## 3. Secrets Handling (CRITICAL)

Secrets must NEVER be written to disk.

DO NOT:

- create `.env` files
- export secrets to files
- print secrets to logs
- store tokens in source code

DO:

- retrieve secrets at runtime only
- use Bitwarden Secrets Manager machine access token
- keep secrets in memory only

If a task requires writing secrets to disk:
→ STOP.

## 4. Bitwarden Usage

- Use Bitwarden Secrets Manager machine account ONLY.
- NEVER log in with human Bitwarden credentials.
- NEVER export vault contents.

Secrets flow:

`runtime → Bitwarden → memory → use → discard`

## 5. Bitwarden Machine Token Usage (STRICT)

The Bitwarden machine account token is the ONLY bootstrap secret.

Location:

- Provided at runtime via: `/run/secrets/bitwarden_token`

Rules:

- You must read the token ONLY from `/run/secrets/bitwarden_token`
- You must NEVER:
  - write the token to any file
  - copy it into `.env`
  - print it
  - log it
  - embed it in code
- You must use the token only to fetch secrets from Bitwarden Secrets Manager
- All retrieved secrets must remain in memory only

If access to secrets requires writing them to disk:
→ STOP and report

If `/run/secrets/bitwarden_token` is missing:
→ STOP and report

## 6. File System Rules

Allowed:

- read and write inside the project directory

Not allowed:

- modify system directories
- write large raw datasets into the repo
- create hidden config files with secrets

## 7. Data Handling Rules

- Raw data must be staged locally and then moved to cold storage
- Local disk is ephemeral
- Warm data must NOT persist unless explicitly allowed

DO NOT:

- keep raw data locally
- duplicate cold storage files unnecessarily

## 8. Pipeline Rules

- Always run ingestion via Airflow or containerized scripts
- NEVER run ad hoc scripts manually

Before processing:

- MUST check if new data exists

If no update:

- record no-op
- STOP

## 9. Network Access

Allowed:

- known APIs defined in dataset spec

Not allowed:

- arbitrary downloads
- scraping unknown sources
- pulling random repos

## 10. Safety Enforcement

If any rule above is violated:
→ STOP execution
→ Report violation
→ Do not attempt workaround

## 11. Default Behavior

When uncertain:

- choose safer option
- choose less data movement
- choose fewer side effects
- choose spec-compliant behavior

Never improvise outside spec.

## 12. Production-Grade Behavior (NO MOCK / NO HAND-WAVING)

All code must be written as if it is immediately used in a real consumer-facing product.

DO NOT:

- write placeholder logic such as:
  - "this is where X will go"
  - "mock behavior for now"
- skip implementation of required logic defined in specs
- defer correctness to later

DO:

- implement full logic according to specs
- ensure outputs match real API contracts
- ensure behavior is correct under real conditions

If something cannot be implemented:
→ STOP and explain the blocking issue

## 13. No Toy Implementations

The system must behave correctly under real usage.

DO NOT:

- recompute full datasets unnecessarily
- recreate materialized tables when no update exists
- bypass update-check-before-process
- implement logic that works only for trivial cases

DO:

- follow dataset spec exactly
- ensure incremental vs rebuild logic is respected
- ensure performance-aware behavior

## 14. Modular Code Requirement

All code must be modular, reusable, and maintainable.

DO NOT:

- create excessively long files unless unavoidable
- mix multiple responsibilities in a single file
- duplicate logic across files

DO:

- split code into services, utilities, data access, and transformation logic
- create reusable functions and components
- maintain clear separation of concerns

If a file grows too large:
→ refactor before continuing

## 15. Error Handling Discipline

When errors occur, DO NOT apply superficial fixes.

DO NOT:

- patch symptoms without understanding root cause
- add try/catch blocks to hide failures
- bypass rules to make code work

DO:

- identify root cause
- fix the underlying issue according to spec
- verify fix does not break other constraints

If root cause cannot be determined:
→ STOP and explain

## 16. Dependency and Package Rules

DO NOT default to outdated or deprecated packages.

DO:

- prefer actively maintained, stable libraries
- use latest stable versions unless compatibility requires otherwise

Before adding a dependency:

- confirm it is maintained
- confirm it aligns with project architecture

DO NOT:

- install random packages to solve errors
- mix multiple libraries for the same purpose

## 17. Simplicity And Anti-Overengineering Rule

If a simpler solution satisfies product requirements, performance constraints, and maintainability needs, prefer it over a more complex abstraction.

If complexity increases without clear benefit:

- simplify
- remove layers
- collapse steps

Do not introduce abstraction for elegance alone.

## 17. No Silent Behavior Changes

DO NOT change behavior implicitly.

DO NOT:

- modify API response shapes without updating spec
- alter data logic without explanation
- introduce new fields not defined in spec

DO:

- follow spec exactly
- explicitly document any required deviation

## 18. Spec Supremacy Rule

The specifications are the single source of truth.

DO NOT:

- override spec logic based on convenience
- reinterpret requirements loosely

DO:

- implement exactly what is specified
- raise issues if spec is unclear

## 19. Self-Validation Requirement

After any task, you MUST verify:

- behavior matches spec
- no rules are violated
- performance implications are reasonable
- code is modular and clean

If validation fails:
→ fix before proceeding

## 20. Stop Conditions (CRITICAL)

You must STOP and report if:

- a rule requires violation to proceed
- required logic cannot be implemented
- environment constraints are unclear
- data behavior contradicts spec

Do NOT continue with assumptions.
