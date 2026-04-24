# Planning Lock Checklist

Use this checklist to determine whether `PLANNING_PROOF` is complete enough to hand off into the hard pre-execution review gate.

Planning lock is not complete until every item below is explicitly satisfied.
Planning lock requires explicit product flow approval evidence, prototype approval evidence, and zero open decisions before the `PLAN_REVIEW_GATE` starts.

## Checklist

### Product

- product flow approval recorded in `ProjectDescription/product_description.md`
- prototype approval recorded in `ProjectDescription/product_description.md`
- Final intended user-visible states are described

### Data

- Required dataset sample evidence recorded in `ProjectDescription/data_reality_check.md`
- Dataset grouping, update logic, and licensing recorded in `ProjectDescription/dataset_inventory.md`
- Data blockers copied into `ProjectDescription/key_decisions.md`

### Prototype

- Frontend/API/backend/data integration evidence recorded
- The primary prototype flow has been exercised end to end
- Prototype-exposed contract or storage issues are documented

### Decisions

- `ProjectDescription/key_decisions.md` has zero open decisions
- Heavy-compute risks are recorded explicitly
- Accepted risks are distinguished from unresolved blockers

### Execution Handoff

- `ProjectDescription/product_description.md` has lock metadata
- `ProjectDescription/frontend_spec.md` has lock metadata
- `ProjectDescription/backend_spec.md` has lock metadata
- `ProjectDescription/backend_api_design_spec.md` has lock metadata
- `ProjectDescription/key_decisions.md` has lock metadata
- Execution-facing docs are marked `locked`
- Ready to enter `docs/review/pre_execution_gate.md` with `Spec Gate Status: in_progress`

## Planning Lock Record

- Planning lock status: `not_started | in_progress | blocked | ready_for_review_gate`
- Date checked:
- Checked by:
- Remaining blockers:
- Notes:
