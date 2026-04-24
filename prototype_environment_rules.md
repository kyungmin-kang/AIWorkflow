# Prototype Environment Rules (STEP 1 BASELINE)

These rules apply during `PLANNING_PROOF`.

They are lighter than `environment_and_execution_rules.md`, but they are still mandatory.

## 1. Secrets

- secrets must never be written to disk
- do not create `.env` files for prototype work
- do not print tokens or credentials to logs
- keep retrieved secrets in memory only

## 2. Real Data Handling

- use only real data from approved sources defined in planning docs
- do not persist raw data in the repository
- keep local samples small and purpose-bound
- record sample scope and evidence in planning docs

## 3. Network Access

- access only known sources required for the prototype
- do not scrape unknown sources
- do not substitute convenience datasets without documenting the change

## 4. Prototype Scope

- build only enough prototype surface to validate the target flow
- prefer proof of seam correctness over polish
- do not turn prototype shortcuts into implicit production assumptions

## 5. Storage And Cleanup

- do not keep hidden raw-data copies in the repository
- document where prototype artifacts live
- treat local prototype artifacts as disposable evidence, not production assets

## 6. Stop Conditions

Stop and escalate to `ProjectDescription/key_decisions.md` if:

- a required secret would need to be written to disk
- the required data source is not actually available or legally usable
- the prototype requires a product, API, or storage redesign not covered by the current planning docs

## 7. Simplicity Rule

- if a simpler prototype path proves the target behavior, prefer it over a heavier abstraction
- do not add prototype layers that no later agent needs to understand or translate
