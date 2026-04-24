# Skill Upgrade Protocol

Use this protocol when battle-tested usage shows that a skill still leaves too much room for inference or drift.

## When To Open A Skill Feedback Entry

Open an entry in `docs/governance/skill_feedback_log.md` when any of the following happen:

- an agent had to infer a missing workflow step that should have been explicit
- a reviewer finds the same skill-level weakness more than once
- a task packet succeeds only because the agent filled in missing procedure from general reasoning
- a skill passes structural checks but still produces ambiguous or low-evidence outputs

## Upgrade Sequence

1. Capture the observation in `skill_feedback_log.md`
2. If the pattern is repeated, route it through `repeated-mistake-capture`
3. Upgrade the skill with `skill-authoring`
4. Update any related governance docs, packet templates, or checks
5. Run:
   - `bash bin/check-harness-consistency.sh .`
   - `bash bin/check-skill-feedback-loop.sh .`
   - `bash bin/run-harness-checks.sh .`
6. Mark the feedback entry `converted` only after the changed skill is in place and the checks are green

## What A Good Skill Upgrade Changes

- replaces vague reminders with named artifacts or explicit document updates
- narrows where the agent is allowed to look for context
- makes stop conditions easier to trigger correctly
- reduces the number of judgment calls needed at runtime
- makes reviewable outputs more concrete

## What Not To Do

- do not mark an entry converted without touching the skill or a directly-related enforcement surface
- do not use this protocol for one-off task mistakes that do not indicate a reusable workflow gap
- do not add more prose if the real problem is a missing artifact, missing decision rule, or missing stop condition
