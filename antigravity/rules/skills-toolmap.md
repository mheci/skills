---
trigger: always_on
description: "Maps the OpenCode tool names used by the skills in ~/.gemini/config/skills to Antigravity equivalents."
---

# OpenCode skills tool map

The skills under `~/.gemini/config/skills` were written for OpenCode. When one names a tool, read it through this table and use the Antigravity equivalent. Do the job with native tools; never skip the step.

| Skill says | Antigravity equivalent |
|---|---|
| `subagent({ agent: "general" })` | `invoke_subagent` with the `poteto-agent` custom agent, or `self`, for work that edits |
| `subagent({ agent: "explore" })` | `invoke_subagent` with the built-in `research` agent (read-only) |
| `subagent({ ..., background: true })` | subagents already run async; no flag needed |
| own git worktree per writer | `invoke_subagent` workspace option `branch` |
| `question` tool | ask in your reply with numbered options, recommendation first |
| `execute` / Code Mode | write a script and run it with `run_command` (`bun` for JS/TS, `python` for Python) |
| `tools.opencode.models` / `opencode models` | not available here; use `model: inherit`/`flash`/`pro` on `invoke_subagent` |
| `~/.config/opencode/skills/<name>/SKILL.md` | `~/.gemini/config/skills/<name>/SKILL.md` |
| `~/.config/opencode/agents/poteto-agent.md` | `~/.gemini/config/agents/poteto-agent.md` |
| `~/.config/opencode/pstack-models.md` | not configured; inherit the parent model and say so |

Where a skill routes work through a panel of different providers (arena, council, interrogate, sol-loop), Antigravity has one provider: run every seat on the inherited model and state that model diversity was not established.
