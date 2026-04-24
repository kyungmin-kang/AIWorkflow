#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"
source "${ROOT}/bin/harness-control-lib.sh"
hc_require_control "${ROOT}"

failures=0

fail() {
  printf 'CONSISTENCY FAIL: %s\n' "$1" >&2
  failures=1
}

require_file() {
  local path="$1"
  [[ -e "${ROOT}/${path}" ]] || fail "missing required file: ${path}"
}

require_fixed() {
  local path="$1" text="$2" message="$3"
  if [[ ! -e "${ROOT}/${path}" ]]; then
    fail "cannot inspect missing file: ${path}"
    return
  fi
  rg -q --fixed-strings -- "${text}" "${ROOT}/${path}" || fail "${message}"
}

require_regex() {
  local path="$1" pattern="$2" message="$3"
  if [[ ! -e "${ROOT}/${path}" ]]; then
    fail "cannot inspect missing file: ${path}"
    return
  fi
  rg -q -- "${pattern}" "${ROOT}/${path}" || fail "${message}"
}

required_files=(
  "AGENTS.md"
  "README.md"
  "prototype_environment_rules.md"
  "environment_and_execution_rules.md"
  "ProjectDescription/manifesto.md"
  "ProjectDescription/one_page_brief.md"
  "ProjectDescription/product_description.md"
  "ProjectDescription/dataset_inventory.md"
  "ProjectDescription/data_reality_check.md"
  "ProjectDescription/frontend_spec.md"
  "ProjectDescription/backend_spec.md"
  "ProjectDescription/backend_api_design_spec.md"
  "ProjectDescription/key_decisions.md"
  "docs/planning/planning_progress.md"
  "docs/planning/planning_lock_checklist.md"
  "docs/execution/implementation_plan.md"
  "docs/execution/implementation_progress.md"
  "docs/execution/cold_storage_inventory.md"
  "docs/startup/planning_startup.md"
  "docs/startup/plan_review_gate_startup.md"
  "docs/startup/execution_startup.md"
  "docs/startup/review_startup.md"
  "docs/review/review_gate_rules.md"
  "docs/review/pre_execution_review_log.md"
  "docs/review/pre_execution_gate.md"
  "docs/review/review_log.md"
  "docs/review/release_gate.md"
  "docs/governance/harness_control.yaml"
  "docs/governance/handoff_protocol.md"
  "docs/governance/agent_routing_table.md"
  "docs/governance/agent_skill_routing.md"
  "docs/governance/repeated_mistakes.md"
  "docs/templates/disposable_prototype_checklist.md"
  "docs/templates/task_packet_schema.md"
  "docs/templates/return_to_planning_note_template.md"
  "task_packets/templates/planning_task_packet.md"
  "task_packets/templates/plan_review_packet.md"
  "task_packets/templates/execution_task_packet.md"
  "task_packets/templates/review_task_packet.md"
  ".agents/agent_index.md"
  ".agents/governance/spec_change_manager.md"
  ".agents/governance/repeated_mistake_reviewer.md"
  "bin/harness-control-lib.sh"
  "bin/verify-harness.sh"
  "bin/check-harness-consistency.sh"
  "bin/check-plan-review-gate.sh"
  "bin/check-release-gate.sh"
  "bin/run-harness-checks.sh"
  "bin/bootstrap-task-packet.sh"
  "bin/route-next-task.sh"
)

for path in "${required_files[@]}"; do
  require_file "${path}"
done

while IFS= read -r agent_name; do
  [[ -z "${agent_name}" ]] && continue
  require_file ".agents/$(hc_agent_field "${ROOT}" "${agent_name}" family)/${agent_name}.md"
done < <(hc_agent_names "${ROOT}")

while IFS= read -r skill_dir; do
  [[ -z "${skill_dir}" ]] && continue
  require_file ".skills/${skill_dir}/SKILL.md"
done < <(find "${ROOT}/.skills" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort)

require_fixed "AGENTS.md" "docs/governance/harness_control.yaml" "AGENTS.md must reference the machine-readable control plane"
require_fixed "AGENTS.md" "prototype_environment_rules.md" "AGENTS.md must direct Step 1 to prototype_environment_rules.md"
require_fixed "AGENTS.md" "bash bin/route-next-task.sh ." "AGENTS.md must use the router as the routing entrypoint"
require_fixed "AGENTS.md" "docs/governance/handoff_protocol.md" "AGENTS.md should reference the handoff protocol"
require_fixed "AGENTS.md" "docs/startup/planning_startup.md" "AGENTS.md must reference the planning startup file"
require_fixed "AGENTS.md" "docs/startup/plan_review_gate_startup.md" "AGENTS.md must reference the plan-review-gate startup file"
require_fixed "AGENTS.md" "docs/startup/execution_startup.md" "AGENTS.md must reference the execution startup file"
require_fixed "AGENTS.md" "docs/startup/review_startup.md" "AGENTS.md must reference the review startup file"
require_fixed "AGENTS.md" "docs/review/pre_execution_gate.md" "AGENTS.md must reference the pre-execution gate"
require_fixed "AGENTS.md" "docs/review/review_gate_rules.md" "AGENTS.md must reference the review gate rules"
require_fixed "AGENTS.md" "Startup Context Rule" "AGENTS.md must define the startup context rule"

require_fixed "README.md" "docs/governance/harness_control.yaml" "README.md must document the machine-readable control plane"
require_fixed "README.md" "prototype_environment_rules.md" "README.md must document the Step 1 rules"
require_fixed "README.md" "docs/planning/planning_lock_checklist.md" "README.md must document the planning lock gate"
require_fixed "README.md" "docs/review/pre_execution_gate.md" "README.md must document the pre-execution gate"
require_fixed "README.md" "bin/route-next-task.sh" "README.md must document the task router"
require_fixed "README.md" "docs/startup/" "README.md should document the step startup docs"

require_fixed "docs/startup/planning_startup.md" "prototype_environment_rules.md" "planning startup must reference prototype_environment_rules.md"
require_fixed "docs/startup/planning_startup.md" "bin/route-next-task.sh . PLANNING_PROOF" "planning startup must use the step-filtered router"
require_fixed "docs/startup/plan_review_gate_startup.md" "docs/review/review_gate_rules.md" "plan-review-gate startup must reference review_gate_rules.md"
require_fixed "docs/startup/plan_review_gate_startup.md" "bin/route-next-task.sh . PLAN_REVIEW_GATE" "plan-review-gate startup must use the step-filtered router"
require_fixed "docs/startup/execution_startup.md" "environment_and_execution_rules.md" "execution startup must reference execution rules"
require_fixed "docs/startup/execution_startup.md" "bin/route-next-task.sh . PRODUCTION_EXECUTION" "execution startup must use the step-filtered router"
require_fixed "docs/startup/review_startup.md" "environment_and_execution_rules.md" "review startup must reference execution rules"
require_fixed "docs/startup/review_startup.md" "bin/route-next-task.sh . REVIEW_DEPLOYMENT" "review startup must use the step-filtered router"

require_fixed "ProjectDescription/key_decisions.md" "docs/planning/planning_lock_checklist.md" "key_decisions.md must reference the formal planning lock checklist"
require_fixed "ProjectDescription/key_decisions.md" "Options considered" "key_decisions.md must define options considered for canonical decisions"
require_fixed "ProjectDescription/key_decisions.md" "Chosen option" "key_decisions.md must define chosen option for canonical decisions"
require_fixed "ProjectDescription/key_decisions.md" "What must NOT change" "key_decisions.md must define What must NOT change for canonical decisions"
require_fixed "ProjectDescription/key_decisions.md" "Confidence" "key_decisions.md must define confidence for canonical decisions"
require_fixed "docs/planning/planning_lock_checklist.md" "product flow approval" "planning_lock_checklist.md must require product flow approval evidence"
require_fixed "docs/planning/planning_lock_checklist.md" "prototype approval" "planning_lock_checklist.md must require prototype approval evidence"
require_fixed "docs/planning/planning_lock_checklist.md" "zero open decisions" "planning_lock_checklist.md must require zero open decisions"
require_fixed "docs/execution/implementation_progress.md" "Decision dependencies checked" "implementation_progress.md must record decision dependencies checked"
require_fixed "docs/execution/implementation_progress.md" "Baseline validation result" "implementation_progress.md must record baseline validation results"
require_fixed "docs/review/review_log.md" "Decision IDs reviewed" "review_log.md must record decision IDs reviewed"
require_fixed "docs/review/review_log.md" "Confidence" "review_log.md must record confidence"
require_fixed "docs/review/pre_execution_review_log.md" "Decision IDs reviewed" "pre_execution_review_log.md must record decision IDs reviewed"
require_fixed "docs/review/pre_execution_review_log.md" "Confidence" "pre_execution_review_log.md must record confidence"
require_fixed "AGENTS.md" "Decision Memory Rule" "AGENTS.md must define the decision memory rule"
require_fixed "AGENTS.md" "Simplicity Rule" "AGENTS.md must define the simplicity rule"

for doc in \
  "ProjectDescription/product_description.md" \
  "ProjectDescription/frontend_spec.md" \
  "ProjectDescription/backend_spec.md" \
  "ProjectDescription/backend_api_design_spec.md" \
  "ProjectDescription/key_decisions.md"; do
  require_fixed "${doc}" "## Lock Metadata" "${doc} must include lock metadata"
  require_regex "${doc}" '^- Status:' "${doc} must include Status in lock metadata"
  require_regex "${doc}" '^- locked_at:' "${doc} must include locked_at in lock metadata"
  require_regex "${doc}" '^- lock_version:' "${doc} must include lock_version in lock metadata"
  require_regex "${doc}" '^- lock_basis:' "${doc} must include lock_basis in lock metadata"
done

for step in $(hc_step_names "${ROOT}"); do
  require_fixed "docs/governance/agent_routing_table.md" "\`${step}\`" "agent_routing_table.md must include step ${step}"
  require_fixed "AGENTS.md" "\`${step}\`" "AGENTS.md must include step ${step}"
  require_fixed "README.md" "\`${step}\`" "README.md must include step ${step}"
  require_file "$(hc_step_field "${ROOT}" "${step}" packet_template)"
  require_file "$(hc_step_field "${ROOT}" "${step}" log_target)"
  require_file "$(hc_step_field "${ROOT}" "${step}" rules_doc)"
done

while IFS= read -r agent_name; do
  [[ -z "${agent_name}" ]] && continue
  display_name="$(hc_agent_field "${ROOT}" "${agent_name}" display_name)"
  default_skill="$(hc_agent_field "${ROOT}" "${agent_name}" default_skill)"
  default_skills_csv="$(hc_agent_default_skills_csv "${ROOT}" "${agent_name}")"
  require_fixed "docs/governance/agent_skill_routing.md" "\`${agent_name}\`" "agent_skill_routing.md must include ${agent_name}"
  require_fixed "docs/governance/agent_skill_routing.md" "| \`${agent_name}\` | ${default_skills_csv} | \`${default_skill}\` |" "agent_skill_routing.md must include the exact routing row for ${agent_name}"
  require_fixed "docs/governance/agent_routing_table.md" "${display_name}" "agent_routing_table.md must include display name ${display_name}"
done < <(hc_agent_names "${ROOT}")

require_fixed "task_packets/templates/planning_task_packet.md" "prototype_environment_rules.md" "planning packet template must require prototype_environment_rules.md"
require_fixed "task_packets/templates/planning_task_packet.md" "docs/planning/planning_progress.md" "planning packet template must point to the planning log"
require_fixed "task_packets/templates/planning_task_packet.md" "Decision Dependencies" "planning packet template must include decision dependencies"
require_fixed "task_packets/templates/plan_review_packet.md" "docs/review/review_gate_rules.md" "plan-review packet template must require review_gate_rules.md"
require_fixed "task_packets/templates/plan_review_packet.md" "docs/review/pre_execution_review_log.md" "plan-review packet template must point to the pre-execution review log"
require_fixed "task_packets/templates/plan_review_packet.md" "docs/review/pre_execution_gate.md" "plan-review packet template must point to the pre-execution gate"
require_fixed "task_packets/templates/plan_review_packet.md" "Decision Dependencies" "plan-review packet template must include decision dependencies"
require_fixed "task_packets/templates/execution_task_packet.md" "docs/execution/implementation_progress.md" "execution packet template must point to the implementation log"
require_fixed "task_packets/templates/execution_task_packet.md" "Decision Dependencies" "execution packet template must include decision dependencies"
require_fixed "task_packets/templates/execution_task_packet.md" "Baseline Validation Bundle" "execution packet template must include the baseline validation bundle"
require_fixed "task_packets/templates/review_task_packet.md" "docs/review/review_log.md" "review packet template must point to the review log"
require_fixed "task_packets/templates/review_task_packet.md" "docs/review/release_gate.md" "review packet template must point to the release gate"
require_fixed "task_packets/templates/review_task_packet.md" "Decision Dependencies" "review packet template must include decision dependencies"
require_fixed "docs/templates/task_packet_schema.md" "- Log Target" "task_packet_schema.md must require Log Target"
require_fixed "docs/templates/task_packet_schema.md" "harness_control.yaml" "task_packet_schema.md must reference the machine-readable routing source"
require_fixed "docs/governance/skill_upgrade_protocol.md" "skill_feedback_log.md" "skill_upgrade_protocol.md must reference the skill feedback log"

require_fixed "bin/bootstrap-task-packet.sh" "harness-control-lib.sh" "bootstrap-task-packet.sh must use the control-plane helper"
require_fixed "bin/bootstrap-task-packet.sh" "hc_agent_has_default_skill" "bootstrap-task-packet.sh must validate packet primary skills through the control plane"
require_fixed "bin/route-next-task.sh" "LOG_TARGET=" "route-next-task.sh must emit the log target"
require_fixed "bin/route-next-task.sh" "PLAN_REVIEW_GATE" "route-next-task.sh must support PLAN_REVIEW_GATE"
require_fixed "bin/route-next-task.sh" "Execution Start Allowed" "route-next-task.sh must enforce the pre-execution gate before production execution"
require_fixed "bin/route-next-task.sh" "harness-control-lib.sh" "route-next-task.sh must use the control-plane helper"
require_fixed "bin/verify-harness.sh" "route-next-task.sh" "verify-harness.sh must smoke-test the router"
require_fixed "bin/verify-harness.sh" "check-plan-review-gate.sh" "verify-harness.sh should require the plan-review gate checker"
require_fixed "bin/verify-harness.sh" "check-skill-feedback-loop.sh" "verify-harness.sh should require the skill feedback loop checker"
require_fixed "bin/run-harness-checks.sh" "route-next-task.sh" "run-harness-checks.sh should exercise the router"
require_fixed "bin/run-harness-checks.sh" "check-plan-review-gate.sh" "run-harness-checks.sh must exercise the plan-review gate checker"
require_fixed "bin/run-harness-checks.sh" "check-skill-feedback-loop.sh" "run-harness-checks.sh must exercise the skill feedback loop checker"
require_fixed ".agents/governance/spec_change_manager.md" "bash bin/check-harness-consistency.sh ." "spec_change_manager must run the concrete consistency check"

validate_skill_file() {
  local file="$1"
  require_regex "${file}" '^---' "${file} must begin with frontmatter"
  require_regex "${file}" '^name:' "${file} must declare a skill name"
  require_regex "${file}" '^## Purpose' "${file} must define its purpose"
  require_regex "${file}" '^## Required Inputs' "${file} must define required inputs"
  require_regex "${file}" '^## Required Pre-Execution Checkpoint' "${file} must define a pre-execution checkpoint"
  require_regex "${file}" '^## Context Boundary Rules' "${file} must define context boundaries"
  require_regex "${file}" '^## Execution Rules' "${file} must define execution rules"
  require_regex "${file}" '^## Stop Conditions' "${file} must define stop conditions"
  require_regex "${file}" '^## Validation Requirements' "${file} must define validation requirements"
  require_regex "${file}" '^## Completion Report' "${file} must define a completion report"
  require_regex "${file}" '^## Success Criteria' "${file} must define success criteria"
  require_regex "${file}" '^## Battle-Test Update Hook' "${file} must define a battle-test update hook"
}

while IFS= read -r skill_file; do
  [[ -z "${skill_file}" ]] && continue
  validate_skill_file "${skill_file#${ROOT}/}"
done < <(find "${ROOT}/.skills" -mindepth 2 -maxdepth 2 -type f -name 'SKILL.md' | sort)

validate_agent_file() {
  local file="$1"
  require_regex "${file}" '^## Role' "${file} must define Role"
  require_regex "${file}" '^## Operating Mode' "${file} must define Operating Mode"
  require_regex "${file}" '^## Required Inputs' "${file} must define Required Inputs"
  require_regex "${file}" '^## Context Boundary' "${file} must define Context Boundary"
  require_regex "${file}" '^## Core Responsibilities' "${file} must define Core Responsibilities"
  require_regex "${file}" '^## Required Working Sequence' "${file} must define Required Working Sequence"
  require_regex "${file}" '^## Required Artifacts' "${file} must define Required Artifacts"
  require_regex "${file}" '^## Must Not Do' "${file} must define Must Not Do"
  require_regex "${file}" '^## Completion Gate' "${file} must define a Completion Gate"
  require_regex "${file}" '^## Stop And Escalate' "${file} must define Stop And Escalate"
}

while IFS= read -r agent_file; do
  [[ -z "${agent_file}" ]] && continue
  validate_agent_file "${agent_file#${ROOT}/}"
done < <(find "${ROOT}/.agents/planning" "${ROOT}/.agents/execution" "${ROOT}/.agents/review" "${ROOT}/.agents/governance" -type f -name '*.md' | sort)

validate_packet_file() {
  local file="$1" step agent_path skill_path agent_name skill_name log_target step_log_target rules_doc
  require_regex "${file}" '^- Task ID:' "${file} must contain Task ID"
  require_regex "${file}" '^- Step:' "${file} must contain Step"
  require_regex "${file}" '^- Phase:' "${file} must contain Phase"
  require_regex "${file}" '^- Assigned Agent:' "${file} must contain Assigned Agent"
  require_regex "${file}" '^- Assigned Skill:' "${file} must contain Assigned Skill"
  require_regex "${file}" '^- Log Target:' "${file} must contain Log Target"
  require_regex "${file}" '^## Goal' "${file} must contain Goal"
  require_regex "${file}" '^## Must Read' "${file} must contain Must Read"
  require_regex "${file}" '^## Decision Dependencies' "${file} must contain Decision Dependencies"
  require_regex "${file}" '^## May Read' "${file} must contain May Read"
  require_regex "${file}" '^## Must Not Read' "${file} must contain Must Not Read"
  require_regex "${file}" '^## Non-Goals' "${file} must contain Non-Goals"

  step="$(rg -o '^- Step: `[^`]+`' "${ROOT}/${file}" | head -n1 | sed -E 's/^- Step: `([^`]+)`/\1/')"
  agent_path="$(rg -o '^- Assigned Agent: `[^`]+`' "${ROOT}/${file}" | head -n1 | sed -E 's/^- Assigned Agent: `([^`]+)`/\1/')"
  skill_path="$(rg -o '^- Assigned Skill: `[^`]+`' "${ROOT}/${file}" | head -n1 | sed -E 's/^- Assigned Skill: `([^`]+)`/\1/')"
  log_target="$(rg -o '^- Log Target: `[^`]+`' "${ROOT}/${file}" | head -n1 | sed -E 's/^- Log Target: `([^`]+)`/\1/')"

  hc_valid_step "${ROOT}" "${step}" || fail "${file} has invalid step ${step}"
  [[ -e "${ROOT}/${agent_path}" ]] || fail "${file} references missing agent ${agent_path}"
  [[ -e "${ROOT}/${skill_path}" ]] || fail "${file} references missing skill ${skill_path}"
  [[ -e "${ROOT}/${log_target}" ]] || fail "${file} references missing log target ${log_target}"

  step_log_target="$(hc_step_field "${ROOT}" "${step}" log_target)"
  [[ "${log_target}" == "${step_log_target}" ]] || fail "${file} log target ${log_target} does not match step log target ${step_log_target}"

  agent_name="$(basename "${agent_path}" .md)"
  skill_name="$(basename "$(dirname "${skill_path}")")"
  [[ "$(hc_agent_field "${ROOT}" "${agent_name}" family)" == "$(hc_step_field "${ROOT}" "${step}" agent_family)" ]] || fail "${file} agent family does not match step family"
  hc_agent_has_default_skill "${ROOT}" "${agent_name}" "${skill_name}" || fail "${file} has invalid packet primary skill ${agent_name}:${skill_name}"

  rules_doc="$(hc_step_field "${ROOT}" "${step}" rules_doc)"
  require_fixed "${file}" "\`${rules_doc}\`" "${file} must include the step rules document ${rules_doc} in Must Read"

  case "${step}" in
    PLANNING_PROOF)
      require_regex "${file}" '^## Evidence To Gather' "${file} planning packet must contain Evidence To Gather"
      require_regex "${file}" '^## Decision Outputs' "${file} planning packet must contain Decision Outputs"
      require_regex "${file}" '^## Planning Log Instructions' "${file} planning packet must contain Planning Log Instructions"
      ;;
    PLAN_REVIEW_GATE)
      require_regex "${file}" '^- Review ID:' "${file} plan-review packet must contain Review ID"
      require_regex "${file}" '^- Review Layer:' "${file} plan-review packet must contain Review Layer"
      require_regex "${file}" '^- Artifact Bundle:' "${file} plan-review packet must contain Artifact Bundle"
      require_regex "${file}" '^- Component:' "${file} plan-review packet must contain Component"
      require_regex "${file}" '^- Gate Stage:' "${file} plan-review packet must contain Gate Stage"
      require_regex "${file}" '^- Score Target:' "${file} plan-review packet must contain Score Target"
      require_regex "${file}" '^- Reviewed Versions:' "${file} plan-review packet must contain Reviewed Versions"
      require_regex "${file}" '^## Review Checklist' "${file} plan-review packet must contain Review Checklist"
      require_regex "${file}" '^## Review Log Instructions' "${file} plan-review packet must contain Review Log Instructions"
      ;;
    PRODUCTION_EXECUTION)
      require_regex "${file}" '^## Pre-Coding Reasoning Checkpoint' "${file} execution packet must contain Pre-Coding Reasoning Checkpoint"
      require_regex "${file}" '^## Validation Plan' "${file} execution packet must contain Validation Plan"
      require_regex "${file}" '^## Baseline Validation Bundle' "${file} execution packet must contain Baseline Validation Bundle"
      require_regex "${file}" '^## Progress Update Instructions' "${file} execution packet must contain Progress Update Instructions"
      ;;
    REVIEW_DEPLOYMENT)
      require_regex "${file}" '^- Review ID:' "${file} review packet must contain Review ID"
      require_regex "${file}" '^## Related Scope' "${file} review packet must contain Related Scope"
      require_regex "${file}" '^## Review Checklist' "${file} review packet must contain Review Checklist"
      require_regex "${file}" '^## Review Log Instructions' "${file} review packet must contain Review Log Instructions"
      ;;
  esac

  if [[ "${step}" != "PLANNING_PROOF" ]]; then
    while IFS= read -r planning_ref; do
      [[ -z "${planning_ref}" ]] && continue
      for field in "- Status:" "- locked_at:" "- lock_version:" "- lock_basis:"; do
        grep -q --fixed-strings -- "${field}" "${ROOT}/${planning_ref}" || fail "${file} references ${planning_ref} but ${planning_ref} is missing ${field}"
      done
    done < <(rg -o 'ProjectDescription/[A-Za-z0-9_./-]+\.md' "${ROOT}/${file}" | sort -u)
  fi
}

while IFS= read -r packet; do
  [[ -z "${packet}" ]] && continue
  validate_packet_file "${packet#${ROOT}/}"
done < <(find "${ROOT}/task_packets" -type f -name '*.md' ! -path "${ROOT}/task_packets/templates/*" | sort)

validate_plan_file() {
  local header="" block="" step="" packet="" packet_step status current_gate_allows_execution
  current_gate_allows_execution=0
  rg -q --fixed-strings -- '- Execution Start Allowed: `yes`' "${ROOT}/docs/review/pre_execution_gate.md" && current_gate_allows_execution=1
  while IFS= read -r line || [[ -n "${line}" ]]; do
    if [[ "${line}" == "### Task "* ]]; then
      if [[ -n "${header}" && "${header}" != *"<TASK-ID>"* && "${block}" != *"<replace"* ]]; then
        for label in "- Step:" "- Status:" "- Packet:" "- Description:" "- Needs:" "- Depends on:" "- Test scenario:" "- Validation:" "- Success criteria:"; do
          [[ "${block}" == *"${label}"* ]] || fail "${header} missing ${label#- }"
        done
        step="$(printf '%s' "${block}" | rg -o -- '- Step: `[^`]+`' | head -n1 | sed -E 's/- Step: `([^`]+)`/\1/')"
        status="$(printf '%s' "${block}" | rg -o -- '- Status: `[^`]+`' | head -n1 | sed -E 's/- Status: `([^`]+)`/\1/')"
        packet="$(printf '%s' "${block}" | rg -o -- '- Packet: `[^`]+`' | head -n1 | sed -E 's/- Packet: `([^`]+)`/\1/')"
        hc_valid_step "${ROOT}" "${step}" || fail "${header} has invalid step ${step}"
        if [[ -n "${packet}" && "${packet}" != task_packets/templates/* ]]; then
          [[ -e "${ROOT}/${packet}" ]] || fail "${header} references missing packet ${packet}"
          packet_step="$(rg -o '^- Step: `[^`]+`' "${ROOT}/${packet}" | head -n1 | sed -E 's/^- Step: `([^`]+)`/\1/')"
          [[ "${packet_step}" == "${step}" ]] || fail "${header} step ${step} does not match packet step ${packet_step}"
        fi
        if [[ "${step}" == "PRODUCTION_EXECUTION" && "${status}" != "blocked" && "${current_gate_allows_execution}" -ne 1 ]]; then
          fail "${header} is a runnable production-execution task before the execution-plan gate allows execution start"
        fi
      fi
      header="${line}"
      block="${line}"$'\n'
      continue
    fi
    [[ -n "${header}" ]] && block+="${line}"$'\n'
  done < "${ROOT}/docs/execution/implementation_plan.md"
}

validate_plan_file

while IFS= read -r ref; do
  [[ -z "${ref}" ]] && continue
  [[ -e "${ROOT}/${ref}" ]] || fail "agent_index references missing file: ${ref}"
done < <(rg -o '\.agents/[A-Za-z0-9_/-]+\.md' "${ROOT}/.agents/agent_index.md" | sort -u)

if [[ "${failures}" -ne 0 ]]; then
  printf 'Harness consistency check failed.\n' >&2
  exit 1
fi

printf 'Harness consistency check passed.\n'
