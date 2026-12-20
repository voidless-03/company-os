# Company OS

An open-source, unified multi-agent **Company Operating System** plugin for [Google Antigravity](https://antigravity.google). Run one coherent CEO → Executive → Department pipeline across all your chats, repositories, and business verticals — while keeping your private company state, metrics, and secrets completely local.

## Org Chart & Coherent Flow

```text
                              CEO (You)
                                  │
                     ┌────────────┴────────────┐
                     ▼                         ▼
             Chief of Staff (COO)            CTO
         (Board, Standups, Triage)   (Arch, Diffs, Security)
                     │                         │
    ┌────────────────┼───────┬─────────┬───────┴─────────┬────────────┐
    ▼                ▼       ▼         ▼                 ▼            ▼
   PM           Researcher Designer  Coder (T1/T2)     ML Eng       Infra
 (Specs &      (Market &   (UI/UX &  (cheap-coder /    (ONNX,      (VPS, DNS,
  Docs)         Evals)     Media)     Antigravity)      LoRA)       Backups)
    │                         │         │
    └─────────────────────────┴────┬────┘
                                   ▼
                               QA Gate
                         (Tests & Visual Check)
                                   │
                           CEO Approval Gate
                     (Deploy / Spend / Publish)
                                   │
        ┌──────────────┬───────────┴──────────┬──────────────┐
        ▼              ▼                      ▼              ▼
  Marketer / Social  Sales                Analytics    Finance / Accountant / Legal / Support
  (SEO, X, Reddit) (Leads, Outreach)     (KPIs, Funnels) (FP&A, Books, Risk, Inbox)
```

### Standard End-to-End Pipeline

```text
Idea / Request → Chief of Staff (log on BOARD.md) → PM (spec + criteria)
  → CTO (architecture + compute tier) → Coder (Tier 1 cheap-coder or Tier 2)
  → QA (tests + browser check) → CEO Gate (approve launch/spend/publish)
  → Marketer / Sales → Analytics & Finance (scorecard + kill/back/bet review)
```

## Cost-Tiered Compute Routing

| Tier | Engine / Model | Used For | Typical Cost |
| :--- | :--- | :--- | :--- |
| **Tier 1** | `opencode` via `cheap-coder` (`qwen/qwen4-35b-a3b` or `:free`) | Copy/CSS tweaks, unit tests, boilerplate, isolated bugfixes | ~\$0.001–\$0.005 / task |
| **Tier 2** | Lighter subagents (`flash` / `flash_lite`) | Research, PM doc updates, board triage, inbox summaries | Low |
| **Tier 3** | Primary Antigravity model | CTO architecture, auth/billing/security, diff review, CEO strategy | Reserved for high leverage |

## What's Included

- **`plugin.json`** — Antigravity plugin manifest (`company-os`).
- **`rules/AGENTS.md`** — Compact (< 3.5 KB) always-on router rule loaded across every chat and repo.
- **`skills/` (21 on-demand skills):**
  - `company-pipeline` — Orchestrates end-to-end flows, cross-vertical standups, weekly reviews, and new-vertical onboarding.
  - `cheap-coder` — Delegates light coding tasks to `opencode` on OpenRouter while Antigravity reviews `git diff` + tests.
  - `role-chief-of-staff`, `role-cto`, `role-pm`, `role-coder`, `role-qa`, `role-designer`, `role-researcher`, `role-marketer`, `role-social`, `role-copywriter`, `role-video-editor`, `role-sales`, `role-analytics`, `role-finance`, `role-accountant`, `role-legal`, `role-infra`, `role-ml`, `role-support`.
- **`templates/org/` & `scripts/init-org.sh`** — Generic starter templates for your private local company brain (`~/.gemini/config/org/`).

## Installation

1. Clone this repository and link it into Antigravity's global plugins folder:
   ```bash
   git clone https://github.com/voidless-03/company-os.git ~/dev/company-os
   mkdir -p ~/.gemini/config/plugins
   ln -s ~/dev/company-os ~/.gemini/config/plugins/company-os
   ```
2. Scaffold your private local org state (never committed to this repo):
   ```bash
   ~/dev/company-os/scripts/init-org.sh
   ```
3. Customize the generated files in `~/.gemini/config/org/`:
   - `CHARTER.md`, `VERTICALS.md`, `BOARD.md`, `DECISIONS.md`, `HANDOFF_PROTOCOL.md`, `TOOLS_MAP.md`.
4. *(Optional, for Tier 1 `cheap-coder`)* Install [OpenCode](https://opencode.ai) and authenticate OpenRouter (`~/.local/share/opencode/auth.json`).

## Example CEO Commands

- *"Run a cross-vertical board standup."*
- *"Run the full pipeline for `<feature>` in `<vertical>` — keep edits on `cheap-coder` where safe."*
- *"Onboard a new vertical called `<name>`."*
- *"Act as Finance Manager and Legal: review vendor spend and license risk for `<model/tool>`."*
- *"Weekly exec review: summarize wins, blockers, and bet/back/kill calls."*

## Privacy Guarantee

This repository contains **only** generic plugin definitions, routing rules, role skills, and blank starter templates. All private company data, repo paths, metrics, secrets, and customer details stay strictly local in `~/.gemini/config/org/`.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
