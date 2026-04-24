#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"

bash "${ROOT}/bin/verify-harness.sh" "${ROOT}"
bash "${ROOT}/bin/route-next-task.sh" "${ROOT}" >/dev/null
bash "${ROOT}/bin/route-next-task.sh" "${ROOT}" PLANNING_PROOF >/dev/null
bash "${ROOT}/bin/route-next-task.sh" "${ROOT}" PLAN_REVIEW_GATE --ignore-blocked >/dev/null
bash "${ROOT}/bin/check-skill-feedback-loop.sh" "${ROOT}"
bash "${ROOT}/bin/check-plan-review-gate.sh" "${ROOT}"
bash "${ROOT}/bin/check-release-gate.sh" "${ROOT}"

printf 'All harness checks passed.\n'
