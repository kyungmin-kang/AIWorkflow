#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"
STEP_FILTER=""
IGNORE_BLOCKED=0

for arg in "${@:2}"; do
  case "${arg}" in
    PLANNING_PROOF|PLAN_REVIEW_GATE|PRODUCTION_EXECUTION|REVIEW_DEPLOYMENT)
      [[ -z "${STEP_FILTER}" ]] || {
        printf 'Only one STEP filter may be provided.\n' >&2
        exit 1
      }
      STEP_FILTER="${arg}"
      ;;
    --ignore-blocked)
      IGNORE_BLOCKED=1
      ;;
    *)
      printf 'Usage: %s [ROOT] [STEP] [--ignore-blocked]\n' "$0" >&2
      exit 1
      ;;
  esac
done

source "$(dirname "${BASH_SOURCE[0]}")/harness-control-lib.sh"
hc_require_control "${ROOT}"

PLAN_FILE="${ROOT}/docs/execution/implementation_plan.md"
PRE_EXEC_GATE_FILE="${ROOT}/docs/review/pre_execution_gate.md"
[[ -e "${PLAN_FILE}" ]] || {
  printf 'Missing implementation plan: %s\n' "${PLAN_FILE}" >&2
  exit 1
}

current_phase=""
task_header=""
task_block=""

pre_execution_start_allowed() {
  [[ -e "${PRE_EXEC_GATE_FILE}" ]] || return 1
  rg -q --fixed-strings -- '- Execution Start Allowed: `yes`' "${PRE_EXEC_GATE_FILE}"
}

validate_and_emit() {
  [[ -z "${task_header}" ]] && return 1
  [[ "${task_header}" == *"<TASK-ID>"* ]] && return 1
  [[ "${task_block}" == *"<replace"* ]] && return 1

  local task_id step status packet agent_path skill_path agent_name skill_name packet_step log_target packet_log_target
  task_id="$(printf '%s\n' "${task_header}" | sed -E 's/^### Task `([^`]+)`.*/\1/')"
  step="$(printf '%s' "${task_block}" | rg -o -- '- Step: `[^`]+`' | head -n1 | sed -E 's/- Step: `([^`]+)`/\1/')"
  status="$(printf '%s' "${task_block}" | rg -o -- '- Status: `[^`]+`' | head -n1 | sed -E 's/- Status: `([^`]+)`/\1/')"
  packet="$(printf '%s' "${task_block}" | rg -o -- '- Packet: `[^`]+`' | head -n1 | sed -E 's/- Packet: `([^`]+)`/\1/')"

  [[ -n "${STEP_FILTER}" && "${step}" != "${STEP_FILTER}" ]] && return 1
  [[ "${status}" == "completed" ]] && return 1

  if [[ "${step}" == "PRODUCTION_EXECUTION" ]] && ! pre_execution_start_allowed; then
    printf 'Production execution is gated off: docs/review/pre_execution_gate.md does not allow execution start.\n' >&2
    exit 1
  fi

  if [[ "${status}" == "blocked" && "${IGNORE_BLOCKED}" -eq 0 ]]; then
    printf 'Blocked task encountered before actionable work: %s (%s)\n' "${task_id}" "${current_phase}" >&2
    exit 1
  fi

  [[ "${status}" == "not_started" || "${status}" == "in_progress" ]] || return 1

  hc_valid_step "${ROOT}" "${step}" || {
    printf 'Task %s has invalid step: %s\n' "${task_id}" "${step}" >&2
    exit 1
  }

  [[ -n "${packet}" && -e "${ROOT}/${packet}" ]] || {
    printf 'Task %s references missing packet: %s\n' "${task_id}" "${packet}" >&2
    exit 1
  }

  packet_step="$(rg -o '^- Step: `[^`]+`' "${ROOT}/${packet}" | head -n1 | sed -E 's/^- Step: `([^`]+)`/\1/')"
  [[ "${packet_step}" == "${step}" ]] || {
    printf 'Task %s step %s does not match packet step %s\n' "${task_id}" "${step}" "${packet_step}" >&2
    exit 1
  }

  agent_path="$(rg -o '^- Assigned Agent: `[^`]+`' "${ROOT}/${packet}" | head -n1 | sed -E 's/^- Assigned Agent: `([^`]+)`/\1/')"
  skill_path="$(rg -o '^- Assigned Skill: `[^`]+`' "${ROOT}/${packet}" | head -n1 | sed -E 's/^- Assigned Skill: `([^`]+)`/\1/')"
  packet_log_target="$(rg -o '^- Log Target: `[^`]+`' "${ROOT}/${packet}" | head -n1 | sed -E 's/^- Log Target: `([^`]+)`/\1/')"
  agent_name="$(basename "${agent_path}" .md)"
  skill_name="$(basename "$(dirname "${skill_path}")")"
  log_target="$(hc_step_field "${ROOT}" "${step}" log_target)"

  [[ -n "${agent_path}" && -e "${ROOT}/${agent_path}" ]] || {
    printf 'Task %s packet references missing agent: %s\n' "${task_id}" "${agent_path}" >&2
    exit 1
  }

  [[ -n "${skill_path}" && -e "${ROOT}/${skill_path}" ]] || {
    printf 'Task %s packet references missing skill: %s\n' "${task_id}" "${skill_path}" >&2
    exit 1
  }

  [[ -n "${packet_log_target}" && -e "${ROOT}/${packet_log_target}" ]] || {
    printf 'Task %s packet references missing log target: %s\n' "${task_id}" "${packet_log_target}" >&2
    exit 1
  }

  [[ "${packet_log_target}" == "${log_target}" ]] || {
    printf 'Task %s packet log target %s does not match step log target %s\n' "${task_id}" "${packet_log_target}" "${log_target}" >&2
    exit 1
  }

  [[ "$(hc_agent_field "${ROOT}" "${agent_name}" family)" == "$(hc_step_field "${ROOT}" "${step}" agent_family)" ]] || {
    printf 'Task %s agent family does not match step family.\n' "${task_id}" >&2
    exit 1
  }

  hc_agent_has_default_skill "${ROOT}" "${agent_name}" "${skill_name}" || {
    printf 'Task %s has invalid packet primary skill for agent %s: %s\n' "${task_id}" "${agent_name}" "${skill_name}" >&2
    exit 1
  }

  printf 'TASK_ID=%s\n' "${task_id}"
  printf 'STEP=%s\n' "${step}"
  printf 'PHASE=%s\n' "${current_phase}"
  printf 'PACKET=%s\n' "${packet}"
  printf 'AGENT=%s\n' "${agent_path}"
  printf 'SKILL=%s\n' "${skill_path}"
  printf 'LOG_TARGET=%s\n' "${log_target}"
  exit 0
}

while IFS= read -r line || [[ -n "${line}" ]]; do
  if [[ "${line}" == "## Phase "* ]]; then
    validate_and_emit || true
    task_header=""
    task_block=""
    current_phase="${line#\#\# }"
    continue
  fi
  if [[ "${line}" == "### Task "* ]]; then
    validate_and_emit || true
    task_header="${line}"
    task_block="${line}"$'\n'
    continue
  fi
  [[ -n "${task_header}" ]] && task_block+="${line}"$'\n'
done < "${PLAN_FILE}"

validate_and_emit || true

printf 'No actionable task found.\n' >&2
exit 1
