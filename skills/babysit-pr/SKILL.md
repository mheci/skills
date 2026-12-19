---
name: babysit-pr
description: Monitor a pull request through CI checks, review bots, and base-branch updates using scripts/pr-wait. Use when the user asks to monitor, watch, or babysit a PR (standalone; inside poteto-mode, use playbooks/babysit.md).
---

# Babysit PR

## Waiting

Never write your own polling or `sleep` loop. Use one watcher per PR: `scripts/pr-wait` from this skill's directory (pass its absolute path; every watcher on a GitHub account shares one rate limit).

```bash
pr-wait <pr> [--repo owner/name] [--until ready|green|any-change]
```

- Requires Python 3 and Unix file locking; on Windows run under Git Bash or WSL (or fall back to `gh` checks on native PowerShell).
- Prints one line per real event. Exits `0` when `--until` is met or the PR merges, `1` when it needs action (failed required check, conflicts, unresolved threads, PR closed), and `2` on bad input.
- Run as a background command (`background: true` in OpenCode; `run_command` in Antigravity) and restart after pushing, handling exit `1`, or resuming.

If a wake needs no action, end your turn silently (never post "still waiting"). If watching fails on GitHub rate limits, check `gh api rate_limit --jq .resources.graphql` and use REST (`gh api repos/<owner>/<repo>/pulls/<n>` and `.../commits/<sha>/check-runs`) when GraphQL is low.

## Reviews and CI

- Act only on checks and comments newer than the latest push. Verify every bot finding against the code before changing anything, and separate real breaks from CI flakes.
- Read `.macroscope/check-run-agents/*.md` if present before replying to Macroscope findings.
- CodeRabbit is advisory: fix real bugs it catches, but never wait for it or hold a merge on it.
- Dismiss false positives or low-value asks with a written reason and resolve the thread (`leaving-pr-comments`).
- Keep the PR small: prove each fix directly, keep a permanent test only if it clears the repo's testing bar, and prefer deleting or narrowing code. If review fixes start growing the PR meaningfully, stop immediately and check with the user.

## Base branch and merge

- Run `git fetch` and check `main` before calling the PR ready or merging. Rebase if `BEHIND`, `DIRTY`, or if new base commits touch this PR's files.
- If another PR makes this one obsolete, stop watching, report it, and ask before closing unless closure was authorized.
- Merge only if explicitly requested (e.g., via `full-send`); otherwise report that the PR is ready.
