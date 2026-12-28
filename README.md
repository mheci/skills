# skills

Personal curated agent skills, global `AGENTS.md` policy, on-demand reference docs, and per-tool config for OpenCode, Codex, and Antigravity on FHS Linux (Arch and Debian) and Windows 11.

> Not sure which skill to use? Open [MINDMAP.md](MINDMAP.md) for Mermaid decision trees, disambiguation tables, and the full 52-skill routing matrix.

## Quick install

All 52 skills under `skills/` work with [`vercel-labs/skills`](https://github.com/vercel-labs/skills):

```bash
# List all available skills
bunx skills add mheci/skills --list

# Install all skills globally (or omit -g for project-local)
bunx skills add mheci/skills -g

# Install specific skills only
bunx skills add mheci/skills --skill grilling --skill full-send -g
```

(`npx skills add ...` works identically.)

> `skills` installs `skills/*` only. Sync `AGENTS.md`, `refs/`, and per-tool files below.

## Sync global instructions (`AGENTS.md` and `refs/`)

Run the sync script from the repo checkout to stage `AGENTS.md` and `refs/*.md` into `~/.agents/` and link `~/.agents/AGENTS.md` into OpenCode, Codex, and Antigravity:

```bash
# Linux (Arch, Debian)
./sync-agents.sh
```

```powershell
# Windows 11 (PowerShell 7 or 5.1)
.\sync-agents.ps1
```

Targets linked to `~/.agents/AGENTS.md`:
- `~/.config/opencode/AGENTS.md` (OpenCode)
- `~/.codex/AGENTS.md` (Codex)
- `~/.gemini/config/AGENTS.md` (Antigravity)

## Layout

- `AGENTS.md`: slim always-loaded core policy (inbox silence, `/unslop` and skill pointers, autonomy and question-tool gates, `~/Projects` + linked worktrees, FHS Linux and Windows 11 defaults, engineering leanings, blast-radius auto-triggers, behavioral verification, `.agents/benchmarks.md` hard-numbers log, zero-silencing, and doc recency).
- `refs/`: six on-demand reference files loaded through context pointers in `AGENTS.md`:
  - `refs/platforms.md`: Arch/Debian and Windows 11 shell, encoding, `mise`/`pixi`/host package hierarchy, and per-OS error traps.
  - `refs/tools.md`: modern CLI utilities and benchmarking/profiling tools.
  - `refs/verification.md`: blast-radius auto-triggers, adversarial reviewer rules, red-green verification, `.agents/benchmarks.md` format, and anti-faking guardrails.
  - `refs/stack-web-js.md`: JS/TS (Bun-first with `bun check`), React, React Native/Expo, Cloudflare Workers, Firebase, SQL.
  - `refs/stack-systems-backend.md`: Python (`uv`/`ruff`/`ty` + `pixi`), Rust, Go, Zig, C/C++, Containers/OCI, Bash/zsh, PowerShell 7.
  - `refs/stack-apps-games.md`: C# and Unity, Godot/GDScript, Flutter and Dart, Kotlin.
- `sync-agents.sh` and `sync-agents.ps1`: stages `AGENTS.md` + `refs/` into `~/.agents/` and links OpenCode, Codex, and Antigravity.
- `skills/`: 52 canonical, deduplicated skills in `agentskills.io` format (`SKILL.md`). Engineering principles (24 total) live inside [`skills/poteto-mode/references/principles.md`](skills/poteto-mode/references/principles.md).
- `MINDMAP.md`: visual decision trees and use-case routing guide.
- `opencode/agents/`: OpenCode custom subagents (`poteto-agent`, `comment-sicko`).
- `antigravity/rules/`: Antigravity-only tool translation rule (`skills-toolmap.md`).
- `antigravity/agents/`: Antigravity custom subagents (`poteto-agent`, `comment-sicko`).

## OpenCode setup

1. Install skills with `bunx skills add mheci/skills -g` (or copy `skills/*` into `~/.config/opencode/skills/`).
2. Copy `opencode/agents/*` into `~/.config/opencode/agents/`.
3. Run `./sync-agents.sh` (Linux) or `.\sync-agents.ps1` (Windows).
4. Optional: install Ponytail (`opencode plugin add @dietrichgebert/ponytail`) and run `@setup-pstack` to generate `~/.config/opencode/pstack-models.md`.

## Codex setup

1. Install skills with `bunx skills add mheci/skills -g` (or link into `~/.codex/skills/`).
2. Run `./sync-agents.sh` (Linux) or `.\sync-agents.ps1` (Windows) to link `~/.codex/AGENTS.md`.

## Antigravity setup

1. Install skills with `bunx skills add mheci/skills -g` (or copy `skills/*` into `~/.gemini/config/skills/`).
2. Copy `antigravity/rules/skills-toolmap.md` into `~/.gemini/config/rules/` (maps OpenCode skill tool names to Antigravity equivalents).
3. Copy `antigravity/agents/*` into `~/.gemini/config/agents/`.
4. Run `./sync-agents.sh` (Linux) or `.\sync-agents.ps1` (Windows) to link `~/.gemini/config/AGENTS.md`.
5. Optional: install Ponytail with `agy plugin install https://github.com/DietrichGebert/ponytail`.
