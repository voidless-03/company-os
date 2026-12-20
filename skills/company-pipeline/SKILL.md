---
name: company-pipeline
description: Orchestrate the end-to-end Company OS multi-agent pipeline across departments and business verticals — feature delivery (Idea -> PM -> CTO -> Coder -> QA -> CEO Gate -> Launch -> Analytics), cross-vertical board standups, weekly executive reviews, and onboarding new verticals.
---

# Company Pipeline Orchestrator

Coordinates all department roles (`role-*`) and shared local org state (`~/.gemini/config/org/`) in one coherent flow across chats and projects.

## Core Workflows

### 1. End-to-End Feature / Initiative Delivery
1. **Chief of Staff (`role-chief-of-staff`):** Check `~/.gemini/config/org/VERTICALS.md`, `BOARD.md`, and `DECISIONS.md`. Assign a task ID and add it to `BOARD.md`.
2. **PM (`role-pm`):** Write a tight spec (problem, exact scope, non-goals, acceptance criteria, review date).
3. **CTO (`role-cto`):** Pick architecture, verify cross-brand isolation, and assign compute tier (`T1` `cheap-coder` vs. `T3` senior).
4. **Coder (`role-coder`) / Designer (`role-designer`) / ML (`role-ml`):** Execute inside the assigned repo using handoff packets (`HANDOFF_PROTOCOL.md`).
5. **QA (`role-qa`):** Run unit/integration tests, browser/visual checks, and isolation checks.
6. **CEO Approval Gate:** Pause with diff summary, test evidence, cost impact, and risk notes before any prod deploy, spend, billing change, or external post.
7. **Marketer (`role-marketer`) / Sales (`role-sales`):** Draft launch assets or outreach (CEO approves before publishing/sending).
8. **Analytics (`role-analytics`) & Finance (`role-finance`):** Track KPIs, cost, and set the `bet` / `back` / `kill` review date on `BOARD.md`.

### 2. Cross-Vertical Board Standup
1. Read `~/.gemini/config/org/BOARD.md`, `VERTICALS.md`, and `DECISIONS.md`.
2. Summarize per vertical: **Done**, **In Progress**, **Blocked / Needs CEO**, **Next Priority**.
3. Flag stale `IN_PROGRESS` items, missing review dates, or pending CEO gates.

### 3. Weekly Executive Review
Dispatch parallel `flash` subagents (when appropriate) for `role-analytics`, `role-finance`, `role-researcher`, and `role-infra`, then synthesize into one brief:
- Portfolio KPIs & margins
- Top 3 wins & top 3 risks
- `bet` / `back` / `kill` recommendations for the CEO

### 4. Onboard a New Vertical
1. Copy the onboarding template from `~/.gemini/config/org/VERTICALS.md`.
2. Confirm repo path, domain, isolation keys (analytics, billing metadata, search console, storage prefix), and initial `bet`/`kill` date.
3. Have `role-infra` check hosting/DNS needs, `role-legal` check licenses/TOS, and `role-chief-of-staff` add the first milestone to `BOARD.md`.
