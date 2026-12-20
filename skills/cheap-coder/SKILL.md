---
name: cheap-coder
description: Delegate light, well-scoped coding tasks (CSS/copy tweaks, boilerplate, unit tests, isolated bugfixes, small refactors) to OpenCode on OpenRouter (qwen/qwen4-35b-a3b at ~$0.001-$0.005/task, or nvidia/nemotron-3.5-lightning:free for $0), while the primary agent plans and reviews the final git diff and tests. Use whenever asked to use cheap-coder, offload light coding, save subscription quota/costs, or batch routine edits.
---

# Cheap Coder (`opencode` + OpenRouter)

Offload routine, well-scoped implementation work to **`opencode`** (configured in `~/.config/opencode/opencode.json` and authenticated via `~/.local/share/opencode/auth.json`) so the primary agent only spends tokens on planning, reviewing diffs, and verifying builds/tests.

## Models

- **Default (fast & ~$0.001–$0.005/task):** `openrouter/qwen/qwen4-35b-a3b`
- **Free fallback ($0):** `openrouter/nvidia/nemotron-3.5-lightning:free`
- **Step-up (only if default struggles twice):** `openrouter/qwen/qwen4-max`

## When to Delegate vs. Keep in Primary Agent

**Delegate to `opencode`:**
- Copy, text, HTML, and CSS polish
- Small single-file or 2–3 file bugfixes with clear repro steps
- Boilerplate endpoints, schemas, config wiring, or mechanical refactors
- Adding or expanding unit tests for existing functions

**Keep in Primary Agent (do NOT delegate):**
- System architecture or cross-service design decisions
- Auth, billing, webhooks, security, or permissions changes
- Production deploys, database migrations, or `.env` / secret handling
- Ambiguous debugging where the root cause is unknown

## Standard Workflow

1. **Snapshot git state first** so the diff is easy to review:
   ```bash
   git -C <repo> status --short
   ```
2. **Invoke `opencode run` with a tightly scoped prompt** naming exact files, acceptance criteria, and the test command:
   ```bash
   cd <repo> && opencode run --auto --archived \
     --model openrouter/qwen/qwen4-35b-a3b \
     "Edit <exact files> to <exact change>. Do not commit, push, deploy, or touch .env files. Run <test command> to verify."
   ```
   - Use `--worktree <name>` for isolated multi-file edits.
   - Use `--format json` when a script parses output.
   - Switch to `--model openrouter/nvidia/nemotron-3.5-lightning:free` for zero-cost drafts.
3. **Review and verify:**
   - Inspect `git -C <repo> diff` carefully for unintended edits or missing edge cases.
   - Re-run tests/build if needed before reporting completion.
   - Escalate to `openrouter/qwen/qwen4-max` or fix directly if one retry still misses.

## Guardrails

- Never let `opencode` run `git commit`, `git push`, deploy commands, or read/modify `.env` secrets.
- Always inspect `git diff` before reporting a delegated change complete.
