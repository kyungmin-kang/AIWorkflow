# Plan Review Gate Startup

Use this file only after reading `AGENTS.md` and confirming the current step is `PLAN_REVIEW_GATE`.

## Minimal Read Path

Read only these items before starting the current pre-execution review:

1. `docs/review/review_gate_rules.md`
2. this file
3. `bash bin/route-next-task.sh . PLAN_REVIEW_GATE`
4. the current task block in `docs/execution/implementation_plan.md`
5. the packet referenced by that task
6. the assigned agent file
7. the assigned skill file
8. only the documents named in the task `Needs` list or packet `Must Read`

## Do Not Preload

Do not preload:

- unrelated planning docs
- unrelated implementation modules
- unrelated review entries
- routing docs unless the current task is routing or governance work
- broad repo history

## Review-Gate Rule

This step produces structured gate decisions, not commentary-only review.

Before a review can count toward the gate, it must contain:

- score
- breakdown
- verdict
- blocking issues or explicit active-challenge statement
- plain-language explanation
- `If ignored, what breaks`

If the packet or evidence is too incomplete, stop with a blocker instead of broadening context.

If the packet names `Decision Dependencies`, review those decision entries directly before scoring.
