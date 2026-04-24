#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"
GATE_FILE="${ROOT}/docs/review/pre_execution_gate.md"
REVIEW_LOG="${ROOT}/docs/review/pre_execution_review_log.md"

if [[ ! -e "${GATE_FILE}" || ! -e "${REVIEW_LOG}" ]]; then
  printf 'Plan review gate check failed: required pre-execution review docs are missing.\n' >&2
  exit 1
fi

if rg -q --fixed-strings -- 'No pre-execution gate recorded yet.' "${GATE_FILE}" && rg -q --fixed-strings -- 'No pre-execution review recorded yet.' "${REVIEW_LOG}"; then
  printf 'Plan review gate check passed.\n'
  exit 0
fi

failures=0

fail() {
  printf 'PLAN REVIEW GATE FAIL: %s\n' "$1" >&2
  failures=1
}

require_nonempty_line() {
  local file="$1" pattern="$2" message="$3"
  rg -q -- "${pattern}" "${file}" || fail "${message}"
}

review_entry_ok() {
  local review_type="$1" gate_stage="$2"
  awk -v review_type="${review_type}" -v gate_stage="${gate_stage}" '
    function flush() {
      if (!in_entry) return
      if (matched_type && matched_stage) {
        if (critical_blank) challenge_ok=active_present
        else challenge_ok=1
        if (!status_ok) ok=0
        if (!score_ok) ok=0
        if (!verdict_ok) ok=0
        if (!packet_ok) ok=0
        if (!versions_ok) ok=0
        if (!why_ok) ok=0
        if (!breaks_ok) ok=0
        if (!challenge_ok) ok=0
        if (!blockers_ok) ok=0
        if (ok) found=1
      }
      in_entry=0
      matched_type=0
      matched_stage=0
      status_ok=0
      score_ok=0
      verdict_ok=0
      packet_ok=0
      versions_ok=0
      why_ok=0
      breaks_ok=0
      challenge_ok=0
      blockers_ok=0
      ok=1
      critical_blank=1
      active_present=0
      unresolved_ok=0
      top3_present=0
    }
    /^### / { flush(); in_entry=1; next }
    !in_entry { next }
    $0 == "- Review type: `" review_type "`" { matched_type=1; next }
    $0 == "- Gate stage: `" gate_stage "`" { matched_stage=1; next }
    $0 == "- Status: `passed`" || $0 == "- Status: `findings_logged`" { status_ok=1; next }
    $0 ~ /^- Score: `[0-9]+\.[0-9] \/ 10`$/ {
      score=$0
      sub(/^- Score: `/, "", score)
      sub(/ \/ 10`$/, "", score)
      if (score + 0 >= 8.5) score_ok=1
      next
    }
    $0 == "- Verdict: `PASS`" { verdict_ok=1; next }
    $0 !~ /^- Packet reviewed:[[:space:]]*$/ && $0 ~ /^- Packet reviewed:/ { packet_ok=1; next }
    $0 !~ /^- Reviewed versions:[[:space:]]*$/ && $0 ~ /^- Reviewed versions:/ { versions_ok=1; next }
    $0 !~ /^- Why this matters \(non-technical explanation\):[[:space:]]*$/ && $0 ~ /^- Why this matters \(non-technical explanation\):/ { why_ok=1; next }
    $0 !~ /^- If ignored, what breaks:[[:space:]]*$/ && $0 ~ /^- If ignored, what breaks:/ { breaks_ok=1; next }
    $0 !~ /^- Unresolved blockers:[[:space:]]*$/ && $0 ~ /^- Unresolved blockers:/ {
      unresolved=$0
      sub(/^- Unresolved blockers:[[:space:]]*/, "", unresolved)
      if (unresolved == "`none`" || unresolved == "none") blockers_ok=1
      next
    }
    $0 !~ /^- Top 3 issues:[[:space:]]*$/ && $0 ~ /^- Top 3 issues:/ { top3_present=1; next }
    $0 ~ /^- Critical issues \(blocking\):/ {
      if ($0 ~ /none/ || $0 ~ /`none`/) critical_blank=1
      else critical_blank=0
      next
    }
    $0 !~ /^- Active challenge statement:[[:space:]]*$/ && $0 ~ /^- Active challenge statement:/ { active_present=1; next }
    END { flush(); exit(found ? 0 : 1) }
  ' "${REVIEW_LOG}"
}

validate_review_entry_fields() {
  local review_type="$1" gate_stage="$2"
  review_entry_ok "${review_type}" "${gate_stage}" || fail "missing valid ${review_type} review entry for ${gate_stage}"
}

spec_gate_status=""
execution_plan_gate_status=""
execution_planning_allowed=""
execution_start_allowed=""
linked_review_ids=""
artifact_version_set=""
unresolved_blockers=""

while IFS= read -r line || [[ -n "${line}" ]]; do
  case "${line}" in
    "- Spec Gate Status:"*) spec_gate_status="$(printf '%s' "${line#- Spec Gate Status: }" | xargs)" ;;
    "- Execution-Plan Gate Status:"*) execution_plan_gate_status="$(printf '%s' "${line#- Execution-Plan Gate Status: }" | xargs)" ;;
    "- Execution Planning Allowed:"*) execution_planning_allowed="$(printf '%s' "${line#- Execution Planning Allowed: }" | xargs)" ;;
    "- Execution Start Allowed:"*) execution_start_allowed="$(printf '%s' "${line#- Execution Start Allowed: }" | xargs)" ;;
    "- Linked review IDs:"*) linked_review_ids="$(printf '%s' "${line#- Linked review IDs: }" | xargs)" ;;
    "- Artifact version set reviewed:"*) artifact_version_set="$(printf '%s' "${line#- Artifact version set reviewed: }" | xargs)" ;;
    "- Unresolved blockers:"*) unresolved_blockers="$(printf '%s' "${line#- Unresolved blockers: }" | xargs)" ;;
  esac
done < "${GATE_FILE}"

if [[ "${spec_gate_status}" == '`passed`' || "${execution_planning_allowed}" == '`yes`' || "${execution_planning_allowed}" == 'yes' ]]; then
  for review_type in architecture_api_spec data_spec ux_functionality_spec efficiency_spec safety_spec pm_planning; do
    validate_review_entry_fields "${review_type}" "spec_gate"
  done
  [[ -n "${linked_review_ids}" ]] || fail "spec gate passed but linked review IDs are missing"
  [[ -n "${artifact_version_set}" ]] || fail "spec gate passed but artifact version set reviewed is missing"
  [[ "${execution_planning_allowed}" == '`yes`' || "${execution_planning_allowed}" == 'yes' ]] || fail "spec gate passed but execution planning is not allowed"
fi

if [[ "${execution_plan_gate_status}" == '`passed`' || "${execution_start_allowed}" == '`yes`' || "${execution_start_allowed}" == 'yes' ]]; then
  for review_type in pm_execution_readiness execution_plan_drift; do
    validate_review_entry_fields "${review_type}" "execution_plan_gate"
  done
  [[ -n "${linked_review_ids}" ]] || fail "execution-plan gate passed but linked review IDs are missing"
  [[ -n "${artifact_version_set}" ]] || fail "execution-plan gate passed but artifact version set reviewed is missing"
  [[ "${execution_start_allowed}" == '`yes`' || "${execution_start_allowed}" == 'yes' ]] || fail "execution-plan gate passed but execution start is not allowed"
fi

if [[ -n "${unresolved_blockers}" && "${unresolved_blockers}" != '`none`' && "${unresolved_blockers}" != 'none' ]]; then
  fail "pre-execution gate has unresolved blockers"
fi

if [[ "${execution_start_allowed}" == '`yes`' || "${execution_start_allowed}" == 'yes' ]]; then
  [[ "${execution_planning_allowed}" == '`yes`' || "${execution_planning_allowed}" == 'yes' ]] || fail "execution start is allowed but execution planning is not allowed"
fi

if [[ "${failures}" -ne 0 ]]; then
  printf 'Plan review gate check failed.\n' >&2
  exit 1
fi

printf 'Plan review gate check passed.\n'
