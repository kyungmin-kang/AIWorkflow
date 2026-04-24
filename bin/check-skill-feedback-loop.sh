#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"

feedback_log="${ROOT}/docs/governance/skill_feedback_log.md"
upgrade_protocol="${ROOT}/docs/governance/skill_upgrade_protocol.md"

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

[[ -f "${feedback_log}" ]] || fail "Missing skill feedback log: ${feedback_log}"
[[ -f "${upgrade_protocol}" ]] || fail "Missing skill upgrade protocol: ${upgrade_protocol}"

grep -q '^# Skill Feedback Log' "${feedback_log}" || fail "skill_feedback_log.md must start with the expected title"
grep -q '^# Skill Upgrade Protocol' "${upgrade_protocol}" || fail "skill_upgrade_protocol.md must start with the expected title"

while IFS= read -r skill_file; do
  rel="${skill_file#${ROOT}/}"
  grep -q '^## Battle-Test Update Hook' "${skill_file}" || fail "${rel} must include a Battle-Test Update Hook section"
done < <(find "${ROOT}/.skills" -mindepth 2 -maxdepth 2 -type f -name 'SKILL.md' | sort)

python3 - <<'PY' "${ROOT}"
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
log = root / "docs/governance/skill_feedback_log.md"
skills_dir = root / ".skills"

existing_skills = {p.parent.name for p in skills_dir.glob("*/SKILL.md")}
text = log.read_text()
for match in re.finditer(r"^- Skill:\s*`?([a-z0-9\-]+)`?\s*$", text, re.M):
    skill = match.group(1)
    if skill not in existing_skills:
        raise SystemExit(f"skill_feedback_log.md references unknown skill: {skill}")
print("Skill feedback loop check passed.")
PY
