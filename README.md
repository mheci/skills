# opencode-skills

My OpenCode skills, agents, and Ponytail setup.

## Layout

- `skills/` holds every skill folder from `~/.config/opencode/skills`.
- `agents/` holds `poteto-agent.md` and `comment-sicko.md`.

## Agent setup

Do these steps in order on a new machine.

1. Copy `skills/*` into `~/.config/opencode/skills/`.
2. Copy `agents/*` into `~/.config/opencode/agents/`.
3. Copy `AGENTS.md` into `~/.config/opencode/AGENTS.md` (the global projects, checks, and documentation/recency policy).
3. Install Ponytail.
   - Run `opencode plugin add @dietrichgebert/ponytail`.
   - Or add `"plugins": ["@dietrichgebert/ponytail"]` to `~/.config/opencode/opencode.json`.
4. Optional. Set the default Ponytail level in `~/.config/ponytail/config.json`, or `%APPDATA%\ponytail\config.json` on Windows:
   ```json
   { "defaultMode": "full" }
   ```
   The levels are `lite`, `full`, `ultra`, and `off`. The default is `full`.
5. Restart OpenCode or reload the plugin.
6. Verify. Run `/ponytail` in a session. The reply names the active level.

Ponytail injects its ruleset every turn and adds `/ponytail`, `/ponytail-review`, `/ponytail-audit`, `/ponytail-debt`, `/ponytail-gain`, and `/ponytail-help`. It is distributed from `DietrichGebert/ponytail` on GitHub and `@dietrichgebert/ponytail` on npm.

Full install options: https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md#opencode

## Antigravity setup

1. Copy `skills/*` into `~/.gemini/config/skills/`.
2. Copy `antigravity/rules/*` into `~/.gemini/config/rules/`.
3. Copy `antigravity/agents/*` into `~/.gemini/config/agents/`.
4. Install Ponytail: `agy plugin install https://github.com/DietrichGebert/ponytail`.

Antigravity has no lifecycle hooks, so levels do not persist there: `antigravity/rules/ponytail.md` pins the ruleset at full every turn, and `/ponytail ultra` loads the ultra skill for a single turn. `antigravity/rules/opencode-skills-toolmap.md` maps the OpenCode tool names the skills use to Antigravity's `invoke_subagent` and friends.

## Checks

Prefer `bun` over `node`, `npm`, and `npx` for tests, builds, linters, and bundled scripts. Use `bun <script>`, `bun test`, `bun run <task>`, and `bunx <package>`. Fall back to `node`, `npm`, or `npx` only when `bun` is not installed or the project requires Node.

For Python, use `ruff` for code checks: `ruff check` (lint and syntax), `ruff format --check` (formatting), and `ruff check --fix` for safe fixes. Fall back to `python -m py_compile` only when `ruff` is not installed.
