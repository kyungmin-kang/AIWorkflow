#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"
RELEASE_GATE="${ROOT}/docs/review/release_gate.md"
REVIEW_LOG="${ROOT}/docs/review/review_log.md"

if [[ ! -e "${RELEASE_GATE}" || ! -e "${REVIEW_LOG}" ]]; then
  printf 'Release gate check failed: required review docs are missing.\n' >&2
  exit 1
fi

failures=0

fail() {
  printf 'RELEASE GATE FAIL: %s\n' "$1" >&2
  failures=1
}

has_review_entry() {
  local release_id="$1" review_type="$2" required_status="${3:-}"
  awk -v release_id="${release_id}" -v review_type="${review_type}" -v required_status="${required_status}" '
    function flush() {
      if (matched_release && matched_type && matched_packet && matched_locked_docs && matched_disposition && (required_status == "" || matched_status)) found=1
      matched_release=0
      matched_type=0
      matched_status=0
      matched_packet=0
      matched_locked_docs=0
      matched_disposition=0
    }
    /^### / { flush(); next }
    $0 == "- Release candidate: " release_id { matched_release=1; next }
    $0 == "- Review type: `" review_type "`" { matched_type=1; next }
    required_status != "" && $0 == "- Status: `" required_status "`" { matched_status=1; next }
    $0 !~ /^- Packet reviewed:[[:space:]]*$/ && $0 ~ /^- Packet reviewed:/ { matched_packet=1; next }
    $0 !~ /^- Locked doc versions reviewed:[[:space:]]*$/ && $0 ~ /^- Locked doc versions reviewed:/ { matched_locked_docs=1; next }
    $0 !~ /^- Final disposition:[[:space:]]*$/ && $0 ~ /^- Final disposition:/ { matched_disposition=1; next }
    END { flush(); exit(found ? 0 : 1) }
  ' "${REVIEW_LOG}"
}

current_id=""
current_status=""
drift_status=""
qa_status=""
security_status=""
open_blockers=""
linked_review_ids=""
spec_version_set=""
final_disposition=""

check_candidate() {
  [[ -z "${current_id}" ]] && return

  if [[ "${current_status}" == "ready" ]]; then
    [[ "${drift_status}" == "passed" ]] || fail "${current_id} is ready but drift review status is ${drift_status:-missing}"
    [[ "${qa_status}" == "passed" ]] || fail "${current_id} is ready but QA review status is ${qa_status:-missing}"
    [[ "${security_status}" == "passed" ]] || fail "${current_id} is ready but security/deployment review status is ${security_status:-missing}"
    if [[ -n "${open_blockers}" && "${open_blockers}" != "none" ]]; then
      fail "${current_id} is ready but open blockers are not none"
    fi
    [[ -n "${linked_review_ids}" ]] || fail "${current_id} is ready but linked review IDs are missing"
    [[ -n "${spec_version_set}" ]] || fail "${current_id} is ready but spec version set reviewed is missing"
    [[ -n "${final_disposition}" ]] || fail "${current_id} is ready but final disposition is missing"
  fi

  if [[ "${current_status}" == "conditionally_ready" ]]; then
    [[ "${drift_status}" != "failed" && "${qa_status}" != "failed" && "${security_status}" != "failed" ]] || fail "${current_id} is conditionally_ready but has a failed review status"
  fi

  if [[ "${current_status}" == "ready" || "${current_status}" == "conditionally_ready" ]]; then
    for review_type in drift qa security_deployment; do
      required_review_status=""
      [[ "${current_status}" == "ready" ]] && required_review_status="passed"
      if ! has_review_entry "${current_id}" "${review_type}" "${required_review_status}"; then
        fail "${current_id} is ${current_status} but missing ${review_type} evidence in review_log.md"
      fi
    done
  fi
}

while IFS= read -r line || [[ -n "${line}" ]]; do
  if [[ "${line}" == '### '* ]]; then
    check_candidate
    current_id="$(printf '%s' "${line}" | sed -E 's/^### `([^`]+)`.*/\1/')"
    current_status=""
    drift_status=""
    qa_status=""
    security_status=""
    open_blockers=""
    linked_review_ids=""
    spec_version_set=""
    final_disposition=""
    continue
  fi
  [[ -z "${current_id}" ]] && continue
  case "${line}" in
    "- Status:"*) current_status="$(printf '%s' "${line#- Status: }" | xargs)" ;;
    "- Linked review IDs:"*) linked_review_ids="$(printf '%s' "${line#- Linked review IDs: }" | xargs)" ;;
    "- Spec version set reviewed:"*) spec_version_set="$(printf '%s' "${line#- Spec version set reviewed: }" | xargs)" ;;
    "- Drift review status:"*) drift_status="$(printf '%s' "${line#- Drift review status: }" | xargs)" ;;
    "- QA review status:"*) qa_status="$(printf '%s' "${line#- QA review status: }" | xargs)" ;;
    "- Security/deployment review status:"*) security_status="$(printf '%s' "${line#- Security/deployment review status: }" | xargs)" ;;
    "- Open blockers:"*) open_blockers="$(printf '%s' "${line#- Open blockers: }" | xargs)" ;;
    "- Final disposition:"*) final_disposition="$(printf '%s' "${line#- Final disposition: }" | xargs)" ;;
  esac
done < "${RELEASE_GATE}"

check_candidate

if [[ "${failures}" -ne 0 ]]; then
  printf 'Release gate check failed.\n' >&2
  exit 1
fi

printf 'Release gate check passed.\n'
