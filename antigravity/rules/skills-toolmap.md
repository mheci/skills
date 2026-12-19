---
trigger: always_on
description: "Maps the OpenCode tool names used by the skills in ~/.gemini/config/skills to Antigravity equivalents."
---

# OpenCode skills tool map

Many skills under `~/.gemini/config/skills` use OpenCode tool names. When a skill names an OpenCode tool, translate it through this table and use the native Antigravity equivalent. Never skip a step because of a tool name difference.

| Skill says | Antigravity equivalent |
|---|---|
| `read`, `write`, `edit` | `read_file`, `write_file`, `edit_file` |
| `shell` / `execute` / Code Mode | `run_command` (`bun` for JS/TS, `python` for Python) |
| `subagent({ agent: "general" })` | `invoke_subagent` with `poteto-agent` (or `self`) for work that edits |
| `subagent({ agent: "explore" })` | `invoke_subagent` with the built-in `research` agent (read-only, no network) |
| `subagent({ ..., background: true })` | `invoke_subagent` runs async by default; no flag needed |
| own git worktree per writer | `invoke_subagent` with `Workspace: "share"` (shared repo storage) or `"branch"` (isolated clone) |
| `question` tool | `ask_question` tool (recommended option first, prefixed `(Recommended)`) |
| `todowrite` | `update_steps` (3-12 steps; keep smaller/larger lists in your reply) |
| `/loop` / `tools.automation.create` | `schedule` (`DurationSeconds` or `CronExpression`) or `/schedule` |
| `control-ui` / OpenCode browser tools | Built-in `browser` subagent (`/browser`) |
| `tools.opencode.models` / `opencode models` | Not available on `invoke_subagent`; use `Model: "inherit"`, `"flash_lite"`, `"flash"`, or `"pro"` (never pass raw slugs) |
| OpenCode session store (`opencode.db`) | `<appDataDir>/brain/<conversation-id>/.system_generated/logs/transcript.jsonl` (compact) / `transcript_full.jsonl` (full) |
| `~/.config/opencode/skills/<name>/SKILL.md` | `~/.gemini/config/skills/<name>/SKILL.md` |
| `~/.config/opencode/agents/poteto-agent.md` | `~/.gemini/config/agents/poteto-agent.md` |
| `~/.config/opencode/pstack-models.md` | Not configured; inherit the parent model and state so |

Notes:
- **Multi-model panels (`arena`, `council`, `interrogate`):** Antigravity uses one provider on `invoke_subagent` tiers; run every seat on the inherited model and state that model diversity was not established.
- **Built-in `/swarm` collision:** Antigravity has a built-in `/swarm` command. If you want the `swarm` skill instead, read `~/.gemini/config/skills/swarm/SKILL.md` directly.
