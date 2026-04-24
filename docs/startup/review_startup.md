# Review Startup

Use this file only after reading `AGENTS.md` and confirming the current step is `REVIEW_DEPLOYMENT`.

## Minimal Read Path

Read only these items before starting the current review task:

1. `environment_and_execution_rules.md`
2. this file
3. `bash bin/route-next-task.sh . REVIEW_DEPLOYMENT`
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
- broad repo history
- routing docs unless the review is specifically about routing or governance drift

## Review Independence Rule

The review pass should have enough context to judge the assigned slice, not to redesign the system.

If independent judgment requires context outside the packet boundary, stop and write a review blocker instead of wandering through the repo.

If the packet names `Decision Dependencies`, review those decision entries directly.
Do not contradict a decided entry without explicitly marking the review as a request to reopen it.
