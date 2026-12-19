---
name: full-send
description: "Autonomous end-to-end execution from current state to a verified, reviewed, green PR — and merge it. Use when the user explicitly says 'full send'. Supports no-merge mode ('full stop' as a standalone command, or 'full send --no-merge') which stops at the merge gate without merging and WIPs the PR immediately on user pushback."
disable-model-invocation: true
---

# Full Send

Complete the task end-to-end unattended, from current state to a merged PR (or ready-to-merge PR in no-merge mode). Only assume full autonomy when the user explicitly says **full send** (or **full stop** / **full send --no-merge** as a standalone mode command, never from casual prose like ending a sentence with "Full stop.").

## Modes

- **Full send (default):** Own the work through a **merged PR**. Grants permission to merge once the merge gate passes, force-push this task's branch with `--force-with-lease` after a rebase, and run whatever direct proof or tests the change needs without asking first (including browser, simulator/device, app, or dev-server checks). This overrides ask-first test rules, not repo rules on *how* to test or what permanent CI tests to keep.
- **No-merge mode (`full stop` / `full send --no-merge`):** Same autonomy and testing permission, but **never merge**. Disable existing auto-merge and remove the PR from any merge queue before work begins (recheck before each push). Stop at the merge gate with the PR open, green, and unmerged.

## Steps

1. **Finish the change:** Create a branch if on the default branch. Make the smallest change that solves the goal.
2. **Prove it:** Verify every change directly (repro before/after, repo checks, or running the app for UI/runtime work). Delete temporary repro tests unless they clear the repo's testing bar.
3. **Review loop:** Run `council` (Mode 1: single-reviewer iterative loop) on the diff to catch bugs, broken callers, or scope creep before opening the PR.
4. **Open the PR:** Rebase onto the latest default branch and use `file-pr` to open a real PR (not a draft) with a short problem/fix summary, a Verification note (`Tests kept: none` is fine when no permanent test cleared the repo's bar), and your model/harness blurb.
5. **Babysit to green:** Use `babysit-pr` (`scripts/pr-wait`) to stay active through CI and review bots. Prove any fixes before pushing, keeping permanent tests only if they clear the repo's bar.
6. **Merge or hand off:**
   - **Full send:** Merge via the repo's normal method (never `--admin`) once the merge gate passes. If a merge queue or auto-merge is used, wait until GitHub shows the PR as merged.
   - **No-merge mode:** Fetch the target branch and verify the live PR is open, not a draft or marked `WIP:`, and not queued for auto-merge. Leave it open and unmerged.
7. **Report:** Share the PR link, final head SHA (or merge commit), verdict, proof, reviewer outcome, decisions made, remaining risks, and (in no-merge mode) whether the PR is open/unmerged or draft/WIP.

## WIP on pushback (no-merge mode)

If the PR is open in no-merge mode and the user pushes back in any way (disagrees with the approach, asks for changes, flags an issue, or questions the diff), mark the PR as WIP immediately before investigating, editing, or replying:

1. Convert the PR to a draft (`gh pr ready --undo`) if not already a draft, and add a `WIP:` prefix to the title if missing.
2. Confirm auto-merge is off and the PR is not in a merge queue.
3. If the PR is already merged or closed, stop and report that immediately.
4. If you cannot convert it to a draft, still add `WIP:`, disable auto-merge, and warn the user that the PR is still mergeable.

Keep the PR in draft with `WIP:` while iterating. Once pushback is resolved and updated commits are pushed, remove `WIP:` and run `gh pr ready` so CI and review bots run on the new head before stopping at the gate. If handing back with unresolved pushback, leave it as draft/`WIP:`.

## Merge gate

All true on the latest commit:

- Proof covers every change in the diff.
- Required checks are green and review bots finished (each finding fixed or dismissed with a written reason via `leaving-pr-comments`; ignore bot "needs human review" stamps if confident).
- No human review still requests changes.
- Branch is up to date with the default branch and mergeable (`BEHIND` or `DIRTY` means rebase and re-verify).

## Asking the user

If blocked (cannot prove the change, merge gate cannot pass, ambiguous goal, obsolete PR, or out-of-scope action like prod/data deletion), use the harness question tool (`question` in OpenCode, `ask_question` in Antigravity) with the PR link, blocker, and concrete options (recommendation first). Decide everything else yourself and list those calls in the final report. If no question tool is available, leave the PR open and unmerged and start your final message with the question.
