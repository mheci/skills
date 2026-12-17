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
| `subagent({ agent: "explore" })` | `invoke_subagent` with the built-in `research` agent (read-only) |
| `subagent({ ..., background: true })` | `invoke_subagent` runs async by default; no flag needed |
| own git worktree per writer | `invoke_subagent` with `Workspace: "branch"` |
| `question` tool | `ask_question` tool (recommended option first, prefixed `(Recommended)`) |
| `todowrite` | `update_steps` |
| `tools.opencode.models` / `opencode models` | not available; use `Model: "inherit"`, `"flash"`, or `"pro"` on `invoke_subagent` |
| `~/.config/opencode/skills/<name>/SKILL.md` | `~/.gemini/config/skills/<name>/SKILL.md` |
| `~/.config/opencode/agents/poteto-agent.md` | `~/.gemini/config/agents/poteto-agent.md` |
| `~/.config/opencode/pstack-models.md` | not configured; inherit the parent model and state so |

Where a skill routes work through a multi-model panel (`arena`, `council`, `interrogate`), Antigravity has one provider: run every seat on the inherited model and state that model diversity was not established.
