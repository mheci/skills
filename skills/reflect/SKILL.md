---
name: reflect
description: Spawn three parallel review subagents over the active transcript, surface learnings, and route each to a concrete edit on an existing skill. Use when the user says reflect.
disable-model-invocation: true
---

# Reflect

Mine the current conversation for durable learnings, then route them into skill edits.

Invoke when the user says "reflect" or "@reflect". Skip when the conversation is trivial, off-topic, or already covered by an existing skill the parent followed correctly. One-offs are not learnings.

## 1. Locate the active transcript

Before fanning out, find this conversation's transcript. Do not read other projects' sessions. That crosses workspace boundaries and reads private chats from unrelated projects.

OpenCode stores sessions in its native database, `%LOCALAPPDATA%\opencode\opencode.db` on Windows or `~/.local/share/opencode/opencode.db` on Linux and macOS. Use the OpenCode session API or a supported history export, scoped to the active workspace. Confirm the session by finding the conversation's opening user prompt in its first user message. If the history is unavailable, pass a tight digest of the session instead.

## 2. Spawn three reviewers in parallel

One round of `subagent` calls with `agent: "general"` and `background: true`, one per reviewer. Reviewers need MCP access to look up the tickets, chat threads, and observability traces the transcript references, so give them the general agent, not a read-only one.

Each reviewer and the synthesizer names a role line in `~/.config/opencode/pstack-models.md` and a default. Set `model` to that line's value, or to the default if the file or the line is missing. Leave `model` unset when the value is `auto` or `inherit-parent`. Enumerate configured models with the native `models` tool (`tools.opencode.models` inside `execute`) or `opencode models`; never guess an ID. If the subagent tool rejects a model, omit `model` and say so. Pick each subagent's reasoning effort per the Subagents section of the **poteto-mode** skill.

| Lens | Role line | Default `model` | Prompt template |
|---|---|---|---|
| Judgment | `reflect judgment, divergent, synthesizer` | `inherit-parent` | `references/judgment-reviewer.md` |
| Tooling | `reflect tooling` | `inherit-parent` | `references/tooling-reviewer.md` |
| Divergent | `reflect judgment, divergent, synthesizer` | `inherit-parent` | `references/divergent-reviewer.md` |

Pass each template verbatim, substituting the transcript path or digest where marked. Reviewers return findings in the subagent's final response.

## 3. Synthesize

One `subagent` call with `agent: "general"` and `background: true`. Use the `model` from the `reflect judgment, divergent, synthesizer` line (default `inherit-parent`, which omits `model`). It spot-verifies citations through MCP. Pass `references/synthesizer.md` verbatim, with each reviewer's full output inlined where marked. It returns an Accepted / Rejected / Backlog list.

## 4. Structural enforcement check

Move any Accepted item that a lint rule, script, metadata flag, or runtime check would enforce more reliably to Backlog. See the **encode-lessons-in-structure** principle skill.

## 5. Apply

Present the synthesizer's full Accepted / Rejected / Backlog output and wait for explicit approval before applying any Accepted edit. The user picks the subset and may redirect routings. Skill changes affect every future agent in the org. Do not auto-apply.

File each Backlog item to your team's devex or backlog tracker without waiting. Only the Accepted list waits for approval.

Never edit a skill under a plugin cache. Before approval, show its destination: `.opencode/skills/<skill>/` in the project or `~/.config/opencode/skills/<skill>/` for the user. After approval, edit the copy in place with `edit` or `write`. Never open a PR or push.

Follow each approved row's Routing exactly:

- Trivial existing-skill edit (a one-line bullet, a tightened sentence, a stale fact corrected): the parent does it directly.
- Substantive existing-skill edit (a new section, a new pattern table, more than ~10 lines): write the section with `edit`, then reread the whole file for coherence. OpenCode has no `create-skill`; follow the Agent Skills format at agentskills.io.
- `tune description: <skill path>` (the skill exists but didn't trigger when it should have): rewrite the frontmatter `description` for better trigger coverage, and say what changed.
- `new skill via create-skill: <kebab-name>`: create `~/.config/opencode/skills/<kebab-name>/SKILL.md` with `write`, using the Agent Skills format. Do not invent the shape ad hoc.

If your environment ships a SKILL.md validator, run it on every touched skill before declaring done.

## 6. Summarize for the user

Short list, no preamble:

- Edits applied: `<skill path>`. What changed, one line each.
- New skills created: `<skill path>`. One line each (rare).
- Backlog filed to the devex tracker: `<issue title>` (`<tags>`). One line each.
- Dropped: one line per rejected finding + reason from the synthesizer.
