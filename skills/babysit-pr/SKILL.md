---
name: babysit-pr
description: Monitor a pull request through CI checks, review bots, and base-branch updates using scripts/pr-wait. Use when the user asks to monitor, watch, or babysit a PR (standalone; inside poteto-mode, use playbooks/babysit.md).
---

# Babysit PR

Monitor an open pull request through CI, review bots, and base-branch updates until it is ready to merge (or merges, if authorized).

Many repos have AI review bots. They are helpful, even if they are not always right.

## Waiting with `pr-wait`

Never write your own watcher, polling loop, or `sleep` loop. Use `scripts/pr-wait` from this skill's directory (pass its absolute path). Never run two watchers on the same PR — every watcher on a GitHub account shares one rate limit.

```bash
pr-wait <pr> [--repo owner/name] [--until ready|green|any-change]
```

- Requires Python 3 and Unix file locking; on Windows run it under Git Bash or WSL (or fall back to checking via `gh` when running on native PowerShell).
- Prints one line per real event. Exits `0` when `--until` is met or the PR merges, `1` when it needs action (failed required check, conflicts, unresolved threads, PR closed), and `2` on bad input.
- Modes:
  - `ready` (default): required checks green, review bots reviewed the head, and no unresolved threads.
  - `green`: required checks only (when the repo has no review bots).
  - `any-change`: exit on the first event.

Run `pr-wait` as a background command (`background: true` in OpenCode; `run_command` with short wait so it backgrounds in Antigravity) so events wake you without polling. Restart it after you push, after handling an exit `1`, and after a resume. It remembers what it already reported, so nothing in between is lost. If another PID already watches the PR, do not start a second one.

When an event needs no action, stay quiet. Never post or say "still waiting".

## GitHub rate limits

`gh pr create`, `gh pr view`, and `gh pr checks` use GraphQL. When GraphQL is exhausted, REST has a separate quota:

- Read a PR: `gh api repos/<owner>/<repo>/pulls/<n>`
- Read check runs: `gh api repos/<owner>/<repo>/commits/<sha>/check-runs`

## Reviews

Only act on checks and comments newer than the latest push. Verify every bot finding against the source before changing code. Fix real findings and CI failures, distinguish repository failures from infrastructure flakes, and reply with a written reason when dismissing false positives.

- If the repo has `.macroscope/check-run-agents/*.md`, read those rules before replying to a Macroscope finding.
- CodeRabbit is advisory: triage real findings, but never wait for it or hold a merge for it.
- Use the `leaving-pr-comments` skill for every comment posted on the user's behalf before resolving a thread.

Keep the PR sized to the user's goal. Review loops tend to grow a PR one cheap-looking fix at a time. Fix real bugs in the intended case; decline the rest with a written reason and list them as follow-ups. Prefer the fix that deletes or narrows code.

## Base branch and merging

Keep an eye on changes to `main` and rebase when needed. `pr-wait` reports when new base commits touch this PR's files, and when the PR becomes `BEHIND` or `DIRTY`.

If an overlapping PR makes this one obsolete, stop monitoring, report it to the user, and ask before closing unless closure was explicitly authorized.

Stop when `pr-wait` exits `0`. Merge only when the user explicitly requested it (e.g., via `full-send`); otherwise report that the PR is ready. Right before merging, run `git fetch` and recheck the PR: never merge when `BEHIND` or `DIRTY`, or when base commits that landed after the last green run touch this PR's files. Rebase, push, and wait for green again.
