# OpenCode native tool mapping

pstack runs here in OpenCode V2. These skills are installed natively under
`~/.config/opencode/skills/`. When a skill names a Cursor or Claude Code tool,
translate it with the table below and keep the same intent. OpenCode is the
active harness, so prefer the native tool over a shell workaround when both can
do the job.

| Skill language | OpenCode native tool |
| --- | --- |
| `Read` | `read` |
| `Write` | `write` |
| `Edit` | `edit` |
| `Grep` | `grep` |
| `Glob` | `glob` |
| `Shell` / `Bash` | `shell` |
| `Task` / `Agent` (subagent) | `subagent` |
| `subagent_type: generalPurpose` | `subagent` with `agent: "general"` |
| read-only explorer | `subagent` with `agent: "explore"` |
| `AskQuestion` / `AskUserQuestion` | `question` |
| `TodoWrite` | `todowrite` |
| `Skill` tool | `skill` tool |
| `WebFetch` | `webfetch` |
| `WebSearch` | `websearch` |
| `run_in_background: true` | `background: true` |
| `environment: "cloud"` | run the subagent locally in its own git worktree |
| `readonly: true` | use `agent: "explore"`, or deny `edit` in that agent's permissions |

## Subagents

The `subagent` tool takes `agent`, `description`, `prompt`, `background`,
`model`, and `sessionID`. Use `agent: "general"` for work that edits, and
`agent: "explore"` for read-only investigation. The pstack subagents are
registered in `~/.config/opencode/agents/`:

- `poteto-agent` for code-writing delegates inside a playbook.
- `comment-sicko` for read-only comment review.

Map the safe parallel set before you spawn: every unit that no other unit's
writes can disturb and that needs no earlier unit's types, artifacts, or
state. Read-only units may share files. Spawn that whole set in one message,
one subagent per unit, and every writer gets its own worktree or output path.
Dependency and write overlap set the wave's size, not a headcount, so a unit
another writer can disturb, or a dependent unit, waits for a later wave. Every brief stands alone: goal, scope, files, how to verify, and what
to report. Keep bulk output in the child and a summary in the parent. Reuse a
child only when the next step needs state that lives there, such as its
checkout or a running process. Otherwise start a fresh child with consolidated
scope.

## Questions

Use the built-in `question` tool for every decision that belongs to the user.
One call can carry the whole frontier. Put the recommended answer first in
`options`, append `(Recommended)` to its label, and describe the tradeoff.
OpenCode adds a free-form answer option, so the user can answer in their own
words.

Facts are not questions. Find them with `read`, `grep`, `glob`, `shell`, or a
`subagent` running `agent: "explore"`. Never ask the user for a fact you could
observe. If the `question` tool is unavailable, ask in chat with the numbered
`❓` format and wait for the answer.

## Skills

Load a skill with the `skill` tool and its exact ID:

```text
skill({ id: "how" })
```

Use the skill's base directory for every relative path in its instructions.
Do not look for a `Skill` tool. In OpenCode, the tool is `skill`.

## Todos

The native todo tool is enabled by `experimental.todo: true` in
`~/.config/opencode/opencode.json`. Use `todowrite` with the complete list and
update it as steps finish. If the tool is unavailable, keep the identical list
in a local scratch file and update that instead.

## Browser and UI

Browser tools live in Code Mode. Load the `browser` skill before the first
call, then call them inside `execute`:

```js
await tools.browser.tabs.open({ url: "http://localhost:3000" });
```

Use `tools.browser.snapshot`, `click`, `fill`, `press`, `screenshot`,
`console`, `network.list`, `cpu.*`, `trace.*`, and `lighthouse` for UI and
runtime verification. For a CLI or TUI, use `shell` with a PTY or a timed
command. The `control-ui` and `control-cli` skills from Cursor are not needed
here; these native tools are their replacement.

## Paths

- User skills: `~/.config/opencode/skills/`
- Project skills: `.opencode/skills/`
- User agents: `~/.config/opencode/agents/`
- Project agents: `.opencode/agents/`
- User commands: `~/.config/opencode/commands/`
- Model sheet: `~/.config/opencode/pstack-models.md`
- Session data: `%LOCALAPPDATA%\opencode\opencode.db` on Windows,
  `~/.local/share/opencode/opencode.db` on Linux and macOS. Use the OpenCode
  session API or a supported history export. Do not read another project's
  sessions.

## Models

OpenCode model IDs are `providerID/modelID`, optionally with a variant as
`providerID/modelID#variant`. Enumerate configured models with the native
`models` tool (`tools.opencode.models` inside `execute`) or `opencode models`.
Never guess an ID. When the user has not chosen a model for a role, omit
`model` so the subagent inherits the parent. The role sheet at
`~/.config/opencode/pstack-models.md` overrides a default only when it names a
configured model. Treat `inherit-parent` and `auto` as "omit `model`".

The pstack defaults name Cursor slugs. If a default is not a configured
OpenCode model, inherit the parent model and say so. For a panel that is meant
to be diverse, use different configured models only when the user chose them.
Otherwise run the panel on the inherited model and state that model diversity
was not established.

## Commands

User-invoked pstack skills also have native commands under
`~/.config/opencode/commands/`. `@poteto-mode <task>` loads the
`poteto-mode` skill and starts the run. `@grilling` (including with-docs mode)
start the Matt Pocock grilling flows. A command is a thin wrapper; the skill
file remains the source of truth.
