# Execution Startup

Use this file only after reading `AGENTS.md` and confirming the current step is `PRODUCTION_EXECUTION`.

## Minimal Read Path

Read only these items before starting the current execution task:

1. `environment_and_execution_rules.md`
2. this file
3. `bash bin/route-next-task.sh . PRODUCTION_EXECUTION`
4. the current task block in `docs/execution/implementation_plan.md`
5. the packet referenced by that task
6. the assigned agent file
7. the assigned skill file
8. only the documents named in the task `Needs` list or packet `Must Read`

## Do Not Preload

Do not preload:

- the full implementation plan
- unrelated planning outputs
- routing tables, unless the current task is packet or governance work
- unrelated modules
- broad repo search results
- deprecated prototype code

## Required Startup Outcome

Before coding, you should know only:

- the bounded task goal
- the locked decisions directly in scope
- the allowed files and modules
- the validation plan
- the progress log target

If any of those is missing, stop and use the return-to-planning or blocker workflow instead of broadening context.

If the packet names `Decision Dependencies`, read those decision entries before acting.
Do not override a decided entry unless the task explicitly reopens it through planning.
