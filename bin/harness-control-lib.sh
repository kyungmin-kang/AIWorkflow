#!/usr/bin/env bash

set -euo pipefail

hc_control_file() {
  local root="$1"
  printf '%s/docs/governance/harness_control.yaml\n' "${root}"
}

hc_require_control() {
  local root="$1"
  local file
  file="$(hc_control_file "${root}")"
  [[ -e "${file}" ]] || {
    printf 'Missing harness control file: %s\n' "${file}" >&2
    return 1
  }
}

hc_step_field() {
  local root="$1" step="$2" field="$3"
  local file
  file="$(hc_control_file "${root}")"
  awk -v step="${step}" -v field="${field}" '
    $0 == "steps:" {in_steps=1; next}
    in_steps && /^[^ ]/ {in_steps=0}
    in_steps && $0 == "  " step ":" {in_step=1; next}
    in_steps && in_step && /^  [A-Z_]+:/ {in_step=0}
    in_steps && in_step && $0 ~ "^    " field ": " {
      sub("^    " field ": ", "")
      print
      exit
    }
  ' "${file}"
}

hc_agent_field() {
  local root="$1" agent="$2" field="$3"
  local file
  file="$(hc_control_file "${root}")"
  awk -v agent="${agent}" -v field="${field}" '
    $0 == "agents:" {in_agents=1; next}
    in_agents && /^[^ ]/ {in_agents=0}
    in_agents && $0 == "  " agent ":" {in_agent=1; next}
    in_agents && in_agent && /^  [a-z0-9_]+:/ {in_agent=0}
    in_agents && in_agent && $0 ~ "^    " field ": " {
      sub("^    " field ": ", "")
      print
      exit
    }
  ' "${file}"
}

hc_agent_has_default_skill() {
  local root="$1" agent="$2" skill="$3"
  local file
  file="$(hc_control_file "${root}")"
  awk -v agent="${agent}" -v skill="${skill}" '
    $0 == "agents:" {in_agents=1; next}
    in_agents && /^[^ ]/ {in_agents=0}
    in_agents && $0 == "  " agent ":" {in_agent=1; next}
    in_agents && in_agent && /^  [a-z0-9_]+:/ {in_agent=0}
    in_agents && in_agent && $0 == "    default_skills:" {in_list=1; next}
    in_agents && in_agent && in_list && /^      - / {
      value=$0
      sub("^      - ", "", value)
      if (value == skill) {
        found=1
        exit
      }
      next
    }
    in_agents && in_agent && in_list && !/^      - / {in_list=0}
    END {exit(found ? 0 : 1)}
  ' "${file}"
}

hc_agent_default_skills_csv() {
  local root="$1" agent="$2"
  local file
  file="$(hc_control_file "${root}")"
  awk -v agent="${agent}" '
    function emit() {
      for (i = 1; i <= count; i++) {
        printf("`%s`", skills[i])
        if (i < count) {
          printf(", ")
        }
      }
      printf("\n")
      emitted=1
    }
    $0 == "agents:" {in_agents=1; next}
    in_agents && /^[^ ]/ {in_agents=0}
    in_agents && $0 == "  " agent ":" {in_agent=1; next}
    in_agents && in_agent && /^  [a-z0-9_]+:$/ {in_agent=0}
    in_agents && in_agent && $0 == "    default_skills:" {in_list=1; next}
    in_agents && in_agent && in_list && /^      - / {
      value=$0
      sub("^      - ", "", value)
      skills[++count]=value
      next
    }
    in_agents && in_agent && in_list && !/^      - / {
      in_list=0
      emit()
      exit
    }
    END {
      if (count > 0 && !emitted) {
        emit()
      }
    }
  ' "${file}"
}

hc_valid_step() {
  local root="$1" step="$2"
  [[ -n "$(hc_step_field "${root}" "${step}" packet_template)" ]]
}

hc_step_names() {
  local root="$1"
  local file
  file="$(hc_control_file "${root}")"
  awk '
    $0 == "steps:" {in_steps=1; next}
    in_steps && /^[^ ]/ {in_steps=0}
    in_steps && /^  [A-Z_]+:$/ {
      value=$0
      sub(/^  /, "", value)
      sub(/:$/, "", value)
      print value
    }
  ' "${file}"
}

hc_agent_names() {
  local root="$1"
  local file
  file="$(hc_control_file "${root}")"
  awk '
    $0 == "agents:" {in_agents=1; next}
    in_agents && /^[^ ]/ {in_agents=0}
    in_agents && /^  [a-z0-9_]+:$/ {
      value=$0
      sub(/^  /, "", value)
      sub(/:$/, "", value)
      print value
    }
  ' "${file}"
}
