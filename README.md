# skills

My agent skills and per-tool configuration for OpenCode, Antigravity, and Hermes.

## Layout

- `skills/` is the canonical skill library. Each folder holds a `SKILL.md`, and all three tools read the same agentskills.io format.
- `opencode/agents/` holds OpenCode subagent definitions.
- `antigravity/rules/` and `antigravity/agents/` hold Antigravity rules and converted agents.
- `hermes/` holds the Hermes configuration example.
- `AGENTS.md` is the global projects, checks, and documentation policy for OpenCode, and this repo's own agent instructions.

## OpenCode setup

1. Copy `skills/*` into `~/.config/opencode/skills/`.
2. Copy `opencode/agents/*` into `~/.config/opencode/agents/`.
3. Copy `AGENTS.md` into `~/.config/opencode/AGENTS.md`.
4. Install Ponytail.
   - Run `opencode plugin add @dietrichgebert/ponytail`.
   - Or add `"plugins": ["@dietrichgebert/ponytail"]` to `~/.config/opencode/opencode.json`.
5. Optional. Set the default Ponytail level in `~/.config/ponytail/config.json`, or `%APPDATA%\ponytail\config.json` on Windows:
   ```json
   { "defaultMode": "full" }
   ```
   The levels are `lite`, `full`, `ultra`, and `off`. The default is `full`.
6. Restart OpenCode or reload the plugin.
7. Verify. Run `/ponytail` in a session. The reply names the active level.

Ponytail injects its ruleset every turn and adds `/ponytail`, `/ponytail-review`, `/ponytail-audit`, `/ponytail-debt`, `/ponytail-gain`, and `/ponytail-help`. It is distributed from `DietrichGebert/ponytail` on GitHub and `@dietrichgebert/ponytail` on npm.

Full install options: https://github.com/DietrichGebert/ponytail/blob/main/INSTALL.md#opencode

## Antigravity setup

1. Copy `skills/*` into `~/.gemini/config/skills/`.
2. Copy `antigravity/rules/*` into `~/.gemini/config/rules/`.
3. Copy `antigravity/agents/*` into `~/.gemini/config/agents/`.
4. Install Ponytail: `agy plugin install https://github.com/DietrichGebert/ponytail`.

Antigravity has no lifecycle hooks, so levels do not persist there: `antigravity/rules/ponytail.md` pins the ruleset at full every turn, and `/ponytail ultra` loads the ultra skill for a single turn. `antigravity/rules/skills-toolmap.md` maps the OpenCode tool names the skills use to Antigravity's `invoke_subagent` and friends.

## Hermes setup

Hermes reads the same `skills/` tree directly. Point it at the clone in `~/.hermes/config.yaml`, or copy `hermes/config.example.yaml` and replace the path:

```yaml
skills:
  external_dirs:
    - ${SKILLS_REPO}/skills
```

Set `SKILLS_REPO` to this checkout, or use an absolute path. For project-local skills, copy or symlink `skills/*` into `<project>/.agents/skills/`. Hermes has no global rules directory, so copy `AGENTS.md` into a project root when you want the projects, checks, and recency policy there.

## Checks

See `AGENTS.md`.
