# Standard Handoff Packet

Use this compact format when delegating between roles, subagents, `cheap-coder`, or new chats:

```markdown
### Handoff: <TASK-ID> — <Short Title>
- **Vertical:** <vertical name & repo path>
- **From → To:** `<role-a>` → `<role-b>` (Tier: `T1` / `T2` / `T3`)
- **Goal:** <1–2 sentences defining done>
- **Exact Files:** <paths allowed to edit or inspect>
- **Constraints / Gates:** <no commits, no deploys, isolation rules, etc.>
- **Acceptance Criteria:** <bulleted verifiable checks>
- **Verification Output:** <test/diff/screenshot summary returned by assignee>
- **Open Risks / Next Gate:** <blockers or CEO approval needed>
```
