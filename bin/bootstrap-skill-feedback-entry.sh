#!/usr/bin/env bash

set -euo pipefail

if [[ $# -lt 1 ]]; then
  printf 'Usage: %s <skill-name> [stage] [agent]\n' "$0" >&2
  exit 1
fi

skill="$1"
stage="${2:-<step>}"
agent="${3:-<agent>}"

cat <<EOF
### \`SF-XXX\`

- Skill: \`${skill}\`
- Triggering stage: \`${stage}\`
- Triggering agent: \`${agent}\`
- Packet or task IDs:
- Failure pattern:
- What the agent inferred that it should not have inferred:
- Missing or weak instruction in the current skill:
- Evidence:
- Recommended skill update:
- Related rule or checker updates:
- Status: \`open\`
- Converted by:
- Files updated:
- Notes:
EOF
