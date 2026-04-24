#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:-.}"

required_paths=(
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
  "docs/governance/skill_feedback_log.md"
  "docs/governance/skill_upgrade_protocol.md"
  "docs/templates/disposable_prototype_checklist.md"
  "docs/templates/task_packet_schema.md"
  "docs/templates/return_to_planning_note_template.md"
  "task_packets/templates/planning_task_packet.md"
  "task_packets/templates/plan_review_packet.md"
  "task_packets/templates/execution_task_packet.md"
  "task_packets/templates/review_task_packet.md"
  ".agents/agent_index.md"
  "bin/harness-control-lib.sh"
  "bin/check-harness-consistency.sh"
  "bin/check-plan-review-gate.sh"
  "bin/check-release-gate.sh"
  "bin/check-skill-feedback-loop.sh"
  "bin/run-harness-checks.sh"
  "bin/bootstrap-skill-feedback-entry.sh"
  "bin/bootstrap-task-packet.sh"
  "bin/route-next-task.sh"
)

missing=0

for path in "${required_paths[@]}"; do
  if [[ ! -e "${ROOT}/${path}" ]]; then
    printf 'MISSING %s\n' "${path}"
    missing=1
  fi
done

if [[ "${missing}" -ne 0 ]]; then
  printf 'Harness verification failed.\n'
  exit 1
fi

bash "${ROOT}/bin/check-harness-consistency.sh" "${ROOT}"
bash "${ROOT}/bin/check-skill-feedback-loop.sh" "${ROOT}"
bash "${ROOT}/bin/check-plan-review-gate.sh" "${ROOT}"
bash "${ROOT}/bin/route-next-task.sh" "${ROOT}" >/dev/null
bash "${ROOT}/bin/route-next-task.sh" "${ROOT}" PLAN_REVIEW_GATE --ignore-blocked >/dev/null
printf 'Harness verification passed.\n'
