# Agent Index

Use separate agents when independent judgment matters.

Primary routing reference:

- `docs/governance/agent_routing_table.md`

## Stage Routing

| Step | Agents |
| --- | --- |
| `PLANNING_PROOF` | Product Planner, Data Reality Agent, Prototype Builder, API/Architecture Planner, Efficiency Auditor, Execution Planner |
| `PLAN_REVIEW_GATE` | Architecture/API Spec Reviewer, Data Spec Reviewer, UX Functionality Spec Reviewer, Efficiency Spec Reviewer, Safety Spec Reviewer, PM Reviewer, Drift Reviewer |
| `PRODUCTION_EXECUTION` | Frontend Execution Agent, Backend Execution Agent, API Execution Agent |
| `REVIEW_DEPLOYMENT` | Drift Reviewer, QA Reviewer, Security/Deployment Reviewer |

## Task-Intent Routing

| Task intent | Primary agent |
| --- | --- |
| Product clarification | `.agents/planning/product_planner.md` |
| Data discovery or data validation | `.agents/planning/data_reality_agent.md` |
| Prototype UI/API/data integration | `.agents/planning/prototype_builder.md` |
| Architecture or API planning | `.agents/planning/api_architecture_planner.md` |
| Efficiency and bottleneck review | `.agents/planning/efficiency_auditor.md` |
| Execution plan or task packet creation | `.agents/planning/execution_planner.md` |
| Architecture or API spec review before execution planning | `.agents/review/architecture_api_spec_reviewer.md` |
| Data spec review before execution planning | `.agents/review/data_spec_reviewer.md` |
| UX functionality review before execution planning | `.agents/review/ux_functionality_spec_reviewer.md` |
| Efficiency spec review before execution planning | `.agents/review/efficiency_spec_reviewer.md` |
| Safety spec review before execution planning | `.agents/review/safety_spec_reviewer.md` |
| PM planning or execution-plan review | `.agents/review/pm_reviewer.md` |
| Execution-plan drift review | `.agents/review/drift_reviewer.md` |
| Production frontend implementation | `.agents/execution/frontend_execution_agent.md` |
| Production backend implementation | `.agents/execution/backend_execution_agent.md` |
| Production API implementation | `.agents/execution/api_execution_agent.md` |
| Drift review | `.agents/review/drift_reviewer.md` |
| QA review | `.agents/review/qa_reviewer.md` |
| Security or deployment review | `.agents/review/security_deployment_reviewer.md` |
| Recurring user-correction or preference rule curation | `.agents/governance/preference_rule_curator.md` |

## Planning Agents

- `.agents/planning/product_planner.md`
- `.agents/planning/data_reality_agent.md`
- `.agents/planning/prototype_builder.md`
- `.agents/planning/api_architecture_planner.md`
- `.agents/planning/efficiency_auditor.md`
- `.agents/planning/execution_planner.md`

## Execution Agents

- `.agents/execution/frontend_execution_agent.md`
- `.agents/execution/backend_execution_agent.md`
- `.agents/execution/api_execution_agent.md`

## Review Agents

- `.agents/review/architecture_api_spec_reviewer.md`
- `.agents/review/data_spec_reviewer.md`
- `.agents/review/ux_functionality_spec_reviewer.md`
- `.agents/review/efficiency_spec_reviewer.md`
- `.agents/review/safety_spec_reviewer.md`
- `.agents/review/pm_reviewer.md`
- `.agents/review/drift_reviewer.md`
- `.agents/review/qa_reviewer.md`
- `.agents/review/security_deployment_reviewer.md`

## Governance Agents

- `.agents/governance/spec_change_manager.md`
- `.agents/governance/repeated_mistake_reviewer.md`
- `.agents/governance/preference_rule_curator.md`
