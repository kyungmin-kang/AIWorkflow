#!/usr/bin/env bash

set -euo pipefail

if [[ $# -lt 5 ]]; then
  printf 'Usage: %s <TASK_ID> <STEP> <PHASE_DIR> <AGENT_FILE> <SKILL_NAME> [TITLE]\n' "$0" >&2
  exit 1
fi

TASK_ID="$1"
STEP_NAME="$2"
PHASE_DIR="$3"
AGENT_FILE="${4%.md}"
SKILL_NAME="$5"
TITLE="${6:-${TASK_ID}}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${ROOT}/bin/harness-control-lib.sh"
hc_require_control "${ROOT}"

AGENT_SKILL_ROUTING_DOC="${ROOT}/docs/governance/agent_skill_routing.md"

escape_replacement() {
  printf '%s' "$1" | sed 's/[&#]/\\&/g'
}

[[ "${AGENT_FILE}" == */* ]] && {
  printf 'AGENT_FILE must be a basename without directory separators: %s\n' "${AGENT_FILE}" >&2
  exit 1
}

hc_valid_step "${ROOT}" "${STEP_NAME}" || {
  printf 'STEP must be one of: '
  hc_step_names "${ROOT}" | paste -sd ', ' -
  printf '\n' >&2
  exit 1
}

AGENT_FAMILY="$(hc_agent_field "${ROOT}" "${AGENT_FILE}" family)"
[[ -n "${AGENT_FAMILY}" ]] || {
  printf 'Unknown agent in harness_control.yaml: %s\n' "${AGENT_FILE}" >&2
  exit 1
}

STEP_FAMILY="$(hc_step_field "${ROOT}" "${STEP_NAME}" agent_family)"
[[ "${AGENT_FAMILY}" == "${STEP_FAMILY}" ]] || {
  printf 'Agent %s belongs to family %s but step %s requires family %s\n' "${AGENT_FILE}" "${AGENT_FAMILY}" "${STEP_NAME}" "${STEP_FAMILY}" >&2
  exit 1
}

hc_agent_has_default_skill "${ROOT}" "${AGENT_FILE}" "${SKILL_NAME}" || {
  printf 'Invalid packet primary skill for agent %s: %s. See %s\n' "${AGENT_FILE}" "${SKILL_NAME}" "${AGENT_SKILL_ROUTING_DOC}" >&2
  exit 1
}

TEMPLATE="${ROOT}/$(hc_step_field "${ROOT}" "${STEP_NAME}" packet_template)"
AGENT_PATH=".agents/${AGENT_FAMILY}/${AGENT_FILE}.md"
SKILL_PATH=".skills/${SKILL_NAME}/SKILL.md"
TARGET_DIR="${ROOT}/task_packets/${PHASE_DIR}"
TARGET_FILE="${TARGET_DIR}/${TASK_ID}.md"

[[ -e "${TEMPLATE}" ]] || {
  printf 'Packet template is missing: %s\n' "${TEMPLATE}" >&2
  exit 1
}

[[ -e "${ROOT}/${AGENT_PATH}" ]] || {
  printf 'Referenced agent does not exist: %s\n' "${AGENT_PATH}" >&2
  exit 1
}

[[ -e "${ROOT}/${SKILL_PATH}" ]] || {
  printf 'Referenced skill does not exist: %s\n' "${SKILL_PATH}" >&2
  exit 1
}

[[ -e "${AGENT_SKILL_ROUTING_DOC}" ]] || {
  printf 'Agent-skill routing doc is missing: %s\n' "${AGENT_SKILL_ROUTING_DOC}" >&2
  exit 1
}

mkdir -p "${TARGET_DIR}"

[[ ! -e "${TARGET_FILE}" ]] || {
  printf 'Refusing to overwrite existing packet: %s\n' "${TARGET_FILE}" >&2
  exit 1
}

TASK_ID_ESCAPED="$(escape_replacement "${TASK_ID}")"
STEP_NAME_ESCAPED="$(escape_replacement "${STEP_NAME}")"
PHASE_DIR_ESCAPED="$(escape_replacement "${PHASE_DIR}")"
AGENT_FILE_ESCAPED="$(escape_replacement "${AGENT_FILE}")"
SKILL_NAME_ESCAPED="$(escape_replacement "${SKILL_NAME}")"
TITLE_ESCAPED="$(escape_replacement "${TITLE}")"

sed \
  -e "s#<TASK-ID>#${TASK_ID_ESCAPED}#g" \
  -e "s#<step-name>#${STEP_NAME_ESCAPED}#g" \
  -e "s#<phase-name>#${PHASE_DIR_ESCAPED}#g" \
  -e "s#<task-title>#${TITLE_ESCAPED}#g" \
  -e "s#<review-title>#${TITLE_ESCAPED}#g" \
  -e "s#<agent-file>#${AGENT_FILE_ESCAPED}#g" \
  -e "s#<skill-name>#${SKILL_NAME_ESCAPED}#g" \
  -e "s#<task-anchor>#${TASK_ID_ESCAPED}#g" \
  "${TEMPLATE}" > "${TARGET_FILE}"

printf 'Created %s\n' "${TARGET_FILE}"
