# Planning Startup

Use this file only after reading `AGENTS.md` and confirming the current step is `PLANNING_PROOF`.

## Minimal Read Path

Read only these items before starting the current planning task:

1. `prototype_environment_rules.md`
2. this file
3. `bash bin/route-next-task.sh . PLANNING_PROOF`
4. the current task block in `docs/execution/implementation_plan.md`
5. the packet referenced by that task
6. the assigned agent file
7. the assigned skill file
8. only the documents named in the task `Needs` list or packet `Must Read`

## Do Not Preload

Do not preload:

- the whole implementation plan
- unrelated planning docs
- routing tables unless the task is routing or governance work
- unrelated prototype files
- execution or review logs unless the packet explicitly requires them

## When To Expand Context

Expand context only if one of these is true:

- the current packet explicitly lists more files
- the assigned skill allows specific `May Read` files
- the current task is itself planning/governance work about routing, packets, or lock state

If more context is needed beyond that, stop and write a blocker or context-expansion note instead of browsing broadly.

## Decision Memory Rule

If the packet names `Decision Dependencies`, read those decision entries before acting.

Do not override a decided entry unless the current task explicitly reopens it.
