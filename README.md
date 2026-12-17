# skills

Personal curated agent skills and configuration for **OpenCode** and **Antigravity**.

> **Not sure which skill to use?** Open **[MINDMAP.md](MINDMAP.md)** for Mermaid decision trees, "which one when?" disambiguation tables, and the full 52-skill routing matrix.

## Quick install (`npx skills` / `bunx skills`)

All 52 skills under `skills/` are compatible with [`vercel-labs/skills`](https://github.com/vercel-labs/skills):

```bash
# List all available skills
npx skills add mheci/skills --list

# Install all skills globally (or omit -g for project-local)
npx skills add mheci/skills -g

# Install specific skills only
npx skills add mheci/skills --skill grilling --skill full-send -g
```

(`bunx skills add ...` works identically.)

> `npx skills` installs `skills/*` only. Rules (`antigravity/rules/`, `AGENTS.md`) and custom subagents (`opencode/agents/`, `antigravity/agents/`) are copied per tool below.

## Layout

- `skills/` — 52 canonical, deduplicated skills in `agentskills.io` format (`SKILL.md`).
  - Engineering principles (24 total) live inside [`skills/poteto-mode/references/principles.md`](skills/poteto-mode/references/principles.md) rather than as 24 separate top-level skills.
- `MINDMAP.md` — Visual decision trees and use-case routing guide.
- `opencode/agents/` — OpenCode custom subagents (`poteto-agent`, `comment-sicko`).
- `antigravity/rules/` — Antigravity always-on rules (`workstation.md`, `verify-with-sources.md`, `skills-toolmap.md`).
- `antigravity/agents/` — Antigravity custom subagents (`poteto-agent`, `comment-sicko`).
- `AGENTS.md` — Global OpenCode policy (projects location, `bun`/`ruff` checks, documentation recency, verification).

## OpenCode setup

1. Install skills with `npx skills add mheci/skills -g` (or copy `skills/*` into `~/.config/opencode/skills/`).
2. Copy `opencode/agents/*` into `~/.config/opencode/agents/`.
3. Copy `AGENTS.md` into `~/.config/opencode/AGENTS.md`.
4. Install Ponytail:
   - Run `opencode plugin add @dietrichgebert/ponytail`, or add `"plugins": ["@dietrichgebert/ponytail"]` to `~/.config/opencode/opencode.json`.
   - Optional: set `{ "defaultMode": "full" }` in `~/.config/ponytail/config.json` (or `%APPDATA%\ponytail\config.json` on Windows).
5. Optional: run `@setup-pstack` in OpenCode to generate `~/.config/opencode/pstack-models.md` for per-role subagent models.
6. Verify by running `/ponytail` in a session.

## Antigravity setup

1. Install skills with `npx skills add mheci/skills -g` (or copy `skills/*` into `~/.gemini/config/skills/`).
2. Copy `antigravity/rules/*` into `~/.gemini/config/rules/`.
3. Copy `antigravity/agents/*` into `~/.gemini/config/agents/`.
4. Install Ponytail: `agy plugin install https://github.com/DietrichGebert/ponytail` (provides the always-on Ponytail rule automatically — no separate `ponytail.md` rule file is needed).

### How Antigravity rules stay conflict-free

- `workstation.md` owns project placement (`~/Vibes/<name>`) and `bun`/`ruff` check defaults.
- `verify-with-sources.md` owns primary-source recency citations and command/test verification discipline.
- `skills-toolmap.md` maps OpenCode tool names (`subagent`, `question`, `shell`, `todowrite`, `/loop`, `control-ui`) to Antigravity equivalents (`invoke_subagent`, `ask_question`, `run_command`, `update_steps`, `schedule`, `browser`).
- The Ponytail plugin owns minimal-diff discipline.

## Checks

See [`AGENTS.md`](AGENTS.md).
