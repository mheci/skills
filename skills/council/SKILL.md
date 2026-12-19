---
name: council
description: "Structured code or design review using subagent reviewers. Supports two modes: (1) single-reviewer iterative review-fix loop (up to 3 rounds, replacing sol-loop) and (2) multi-delegate scored panel review (N reviewers out of 10). Use when the user says 'council', 'review loop', or wants an iterative or multi-reviewer audit."
disable-model-invocation: true
---

# Council

Structured subagent review for code changes or designs before (or after) opening a PR.

Before starting a review, address outstanding PR comments, fix known issues, and run relevant local checks. Give reviewers the updated implementation; do not defer known fixes until reviews return. (Skip fixes only if the user wants to discard the implementation and explore new ideas.)

## Choose a mode

- **Iterative loop mode (default for pre-PR hardening / `full-send`):** 1 reviewer, up to 3 rounds (5 for security, auth, data loss, or concurrency with an open blocker). Minimal fixes between rounds until `APPROVE`.
- **Scored panel mode (default when the user says `council` for multi-perspective audit):** 2-3 independent read-only delegates in parallel, each giving a score out of 10, summarized into a round-by-round score table.

## Selecting reviewer models

- **OpenCode:** Enumerate configured models via `tools.opencode.models` or `opencode models`. Never guess a model slug. Use the models the user named, or pick distinct configured models for a panel. If only one model is configured, run on the inherited model and state that model diversity was not established.
- **Antigravity:** Spawn delegates with `invoke_subagent` (`research` for read-only review, or `self`/`poteto-agent` if running commands). Antigravity uses one provider, so run seats on the inherited model and state that model diversity was not established.

Do not edit scoped files while any reviewer is still reading the same checkout.

## Scope

Run `git status --short`. Do not stash, discard, or include unrelated changes. Find the base after `git fetch origin`:

- **PR:** `gh pr view <n> --json baseRefName,headRefOid`, then `git merge-base HEAD origin/<baseRefName>`.
- **Local:** `git merge-base HEAD origin/<default-branch>` (or `HEAD` for uncommitted changes only).

Use one diff command across all rounds. State intent and out-of-scope in 1-2 sentences, and include check results in the brief.

## Mode 1: Iterative review-fix loop

- **Budget:** Default 3 rounds (extend to 5 only for security, auth, permissions, data loss, or state/concurrency while a blocker or should stays open with evidence). Stop early if a round returns only nits.
- **One reviewer only.** The reviewer must not edit, commit, push, comment on PRs, or spawn subagents.
- **Keep a ledger:** stable ID (`R1`, `R2`, ...), severity (`blocker`, `should`, `nit`), outcome (`fixed`, `disagree`, `declined`), and evidence.

**Round 1 brief:**

```text
Review only. Do not edit, commit, push, comment on PRs, or start subagents.
Repo: <abs path> | Base: <sha> | Intent: <intent> | Out of scope: <scope> | Checks: <results>
Inspect: git diff <base> [-- <paths>] and git status --short (read untracked).
Read surrounding code. Find bugs, broken callers, and mismatch with intent.
Skip style unless it hides a bug. Hold to the smallest change. Flag code, tests, or guards the intent does not need.
Severity: blocker = intended case wrong; should = real bug callers will hit; nit = rest.
Reply with:
VERDICT: APPROVE or CHANGES
R1 [blocker|should|nit] <file>:<line> <claim>. Fix: <suggestion>
```

**Answering findings:**

- **Agree:** Make the smallest fix (prefer deleting or narrowing over adding new abstractions). Prove the fix directly; keep a permanent test only if it clears the repo's testing bar (otherwise delete temporary repro tests after verifying).
- **Disagree:** State why with concrete evidence (`file:line`, test, command output).
- **Out of scope / nit:** Decline in one line and list as follow-up.

Re-run checks and `git diff --shortstat <base>`. If review grew the diff unnecessarily, cut first. Only start the next round if budget remains and a `blocker`/`should` is open or behavior code changed. Pass the ledger so the reviewer checks only open IDs and changed code.

**Stop condition:** `APPROVE` on the current behavior diff with no open `blocker`/`should`, OR budget ends / an item stays disputed after two replies (present both sides in 2-3 lines each for the user to decide; budget exhaustion is not approval).

## Mode 2: Scored multi-delegate panel

1. Spawn 2-3 parallel read-only delegates with the request, diff/scope, and intent. Ask each for concrete findings and a score out of 10.
2. When a result arrives, verify its findings against the code immediately (do not edit while other delegates still read the same checkout).
3. Summarize findings, disagreements, and recommended next steps.
4. If you agree with recommendations, apply minimal fixes, re-run checks, and run a fresh round until delegates are satisfied. Fight scope creep relentlessly.

**PR / final report score table:**

If the work ends in a PR, place this section in the PR description (above the model/harness line); edit the description rather than posting a comment. If there is no PR, put it in the final reply:

```markdown
## Council review

Rounds: 2

| Delegate | Round 1 | Round 2 |
| --- | --- | --- |
| Reviewer 1 (<model>) | 7/10 | 9/10 |
| Reviewer 2 (<model>) | 8/10 | 10/10 |
```

If a delegate gives no score, write `no score`. Never invent one.

## Report

Summarize: mode used, rounds, model(s) (noting if model diversity was not established), diff size before/after, fixed vs declined findings with reasons, and whether changes were pushed.
