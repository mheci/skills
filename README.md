# skills

Personal agent setup for OpenCode, Codex, and Antigravity on FHS Linux (Arch and Debian) and Windows 11. Combines a slim global `AGENTS.md`, six on-demand reference docs under `refs/`, curated local skills, and automated `npx skills` installation of upstream packs (tstack, pstack, Matt Pocock, Game Studios, Android, and web/mobile design packs).

## Agent auto-install instructions

When a user points an agent at `mheci/skills` to set up their environment, execute the full bootstrap automatically without vendoring upstream repos manually:

1. Clone this repository (or use the current checkout) and run the installer script:
   - Linux (Arch, Debian): `./install.sh` (pass `--core-only` to skip extra web/mobile packs)
   - Windows 11 (PowerShell 7 or 5.1): `.\install.ps1` (pass `-CoreOnly` to skip extra packs)
2. If running without a local clone, install every pack listed in [`skills-manifest.json`](skills-manifest.json) with `npx --yes skills add <source> -g -y --skill '*' -a opencode -a codex -a antigravity`, then stage `AGENTS.md` and `refs/*.md` into `~/.agents/` and link `~/.agents/AGENTS.md` to `~/.config/opencode/AGENTS.md`, `~/.codex/AGENTS.md`, and `~/.gemini/config/AGENTS.md`.

### Direct `npx skills` commands (core packs)

```bash
npx --yes skills add mheci/skills -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add t3dotgg/tstack -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add https://github.com/cursor/plugins/tree/main/pstack -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add mattpocock/skills -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add Donchitos/Claude-Code-Game-Studios -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add android/skills -g -y --skill '*' -a opencode -a codex -a antigravity
```

Extra web and mobile packs (also installed by `install.sh` / `install.ps1` unless `--core-only` is passed):

```bash
npx --yes skills add expo/skills -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add vercel-labs/agent-skills -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add shadcn-ui/ui -g -y --skill '*' -a opencode -a codex -a antigravity
npx --yes skills add pbakaus/impeccable -g -y --skill '*' -a opencode -a codex -a antigravity
```

## Sync global `AGENTS.md` and `refs/` only

If skills are already installed and you only want to refresh `~/.agents/AGENTS.md`, `~/.agents/refs/*.md`, and the links into OpenCode, Codex, and Antigravity:

```bash
# Linux
./sync-agents.sh
```

```powershell
# Windows 11
.\sync-agents.ps1
```

## Layout

- `AGENTS.md`: slim always-loaded core policy (inbox silence, `/unslop` and skill pointers, autonomy and question-tool gates, `~/Projects` + linked worktrees, FHS Linux and Windows 11 defaults, engineering leanings, blast-radius auto-triggers, behavioral verification, `.agents/benchmarks.md` hard-numbers log, zero-silencing, and doc recency).
- `refs/`: six on-demand reference files loaded through context pointers in `AGENTS.md`:
  - `refs/platforms.md`: Arch/Debian and Windows 11 shells, encoding, `mise`/`pixi`/host package hierarchy, and per-OS error traps.
  - `refs/tools.md`: modern CLI utilities and benchmarking/profiling tools.
  - `refs/verification.md`: blast-radius auto-triggers, adversarial reviewer rules, red-green verification, `.agents/benchmarks.md` format, and anti-faking guardrails.
  - `refs/stack-web-js.md`: JS/TS (Bun-first with `bun check`), React, React Native/Expo, Cloudflare Workers, Firebase, SQL.
  - `refs/stack-systems-backend.md`: Python (`uv`/`ruff`/`ty` + `pixi`), Rust, Go, Zig, C/C++, Containers/OCI, Bash/zsh, PowerShell 7.
  - `refs/stack-apps-games.md`: C# and Unity, Godot/GDScript, Flutter and Dart, Kotlin.
- `skills-manifest.json`: declarative list of all local and upstream skill packs installed via `npx skills`.
- `install.sh` and `install.ps1`: full cross-platform bootstrap (runs `npx skills add` for every pack, syncs `AGENTS.md` + `refs/`, and copies per-tool subagent/rule files).
- `sync-agents.sh` and `sync-agents.ps1`: stages `AGENTS.md` + `refs/` into `~/.agents/` and links OpenCode, Codex, and Antigravity.
- `skills/`: 10 curated standalone skills kept directly in this repo (`awesome-design-md`, `cancel-flows`, `frontend-design`, `mcp-builder`, `onboarding-flows`, `paywall-design`, `skill-creator`, `ui-ux-pro-max`, `webapp-testing`, `you-should-know`). Upstream packs (`tstack`, `pstack`, `mattpocock/skills`, `Game Studios`, `android/skills`, etc.) are pulled directly from upstream via `npx skills` instead of vendored copies.
- `MINDMAP.md`: visual decision trees and use-case routing guide.
- `opencode/agents/`: OpenCode custom subagents (`poteto-agent`, `comment-sicko`).
- `antigravity/rules/`: Antigravity-only tool translation rule (`skills-toolmap.md`).
- `antigravity/agents/`: Antigravity custom subagents (`poteto-agent`, `comment-sicko`).
