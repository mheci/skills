---
name: full-send
description: "Autonomous end-to-end execution from current state to a verified, reviewed, green PR — and merge it. Use when the user explicitly says 'full send'. Supports no-merge mode ('full stop' as a standalone command, or 'full send --no-merge') which completes every step but stops at the merge gate without merging."
disable-model-invocation: true
---

# Full Send

If the user triggered this, they are not watching this thread and want you to complete the work end-to-end autonomously. Your updates and final message go unread until after you stop.

Do not assume full autonomy unless the user explicitly requested **full send** (or **full stop** / **full send --no-merge** as an explicit mode command, never from casual prose like ending a sentence with "Full stop.").

## Modes

- **Full send (default):** Own the work from its current state to a **merged PR**. Grants permission to merge once the merge gate passes, force-push the PR's own branch with `--force-with-lease` after a rebase, and run whatever test/verification methods Proof needs without asking first.
- **No-merge mode (`full stop` / `full send --no-merge`):** Follow every step below including testing permission, review, and babysitting, but **never merge**. Disable existing auto-merge and remove the PR from any merge queue before work begins (recheck before each push). Stop at the merge gate with the PR open, green, and ready for the user to merge.

## Testing permission

An explicit full-send or no-merge-mode request replaces ask-first / leave-testing-to-the-user rules for this task. That includes browser automation, simulators/devices, running the app or a dev server, screenshots, and visual checks. Use the method that gives direct proof and list it in the report.

Rules about _how_ to test still apply. This permission covers only the tests needed for this task; it does not grant permission for production changes, data deletion, or bypassing a harness/system approval prompt.

## Steps

1. **Finish the change.** Complete the goal with the smallest change that works. Fix the case that happened, not every hypothetical case. If on the default branch, create a feature branch first.
2. **Prove it.** Get direct proof for every change you made (see **Proof**).
3. **Review loop.** Run `council` (single-reviewer iterative mode) on the diff to catch bugs, broken callers, or scope creep before opening the PR.
4. **File the PR** with `file-pr`. Rebase onto the latest default branch first. Add one short line to the PR description stating how you proved the change.
5. **Babysit the PR** with `babysit-pr` (`scripts/pr-wait`). Fix real findings and CI failures; get proof for each fix before pushing.
6. **Merge or hand off:**
   - **Full send:** Merge when the merge gate passes.
   - **No-merge mode:** Fetch the target branch, verify the live PR is open, not a draft, not queued for auto-merge, and passes the merge gate. Leave it open and unmerged.
7. **Report** in your final message: the PR link, final head SHA (or merge commit), verdict, your proof, reviewer outcome, each decision you made for the user, and any remaining risks.

Stay active from step 1 to step 7. Wait with `pr-wait` from `babysit-pr` so events wake you instead of ending your turn while checks or bots are pending.

## Proof

Proof is evidence you observed yourself in this session: command output, a reproduction, or a screenshot. Use the most direct proof the change allows:

- Reproduce the original failure, apply the fix, then watch the same reproduction pass.
- Run the checks that the repo's CI runs (typecheck, lint, tests).
- Add one focused test that fails without the fix when the behavior has none and the repo has a test setup.
- For UI and runtime behavior, run the app and inspect the change. Green mocked tests do not prove the user experience works.

When you cannot find a way to prove a change, you do not have full confidence — ask the user.

## Merge gate

Full confidence means all of these are true on the latest commit:

- Your proof covers every change in the diff.
- Required checks are green.
- Review bots have finished, and each finding is fixed or dismissed with a written reason (using `leaving-pr-comments`).
- No human review still requests changes.
- The branch is up to date with the default branch, and GitHub reports it as mergeable.

In full-send mode, merge with the method the repo uses (check allowed methods and recent merged PRs). If the repo uses a merge queue or auto-merge, stay until GitHub reports the PR as merged. Never use `--admin` or bypass branch protection.

## Asking the user

Use the harness's native question tool (`question` in OpenCode, `ask_question` in Antigravity) so the session clearly shows it is waiting. Include the PR link, what blocks you, and concrete options with your recommendation first.

Ask only when you cannot continue alone:

- You cannot prove the change.
- The merge gate cannot pass and you cannot fix it yourself.
- The next step is outside the grant (deleting data, touching production, changing things outside the repo, closing a PR, or force-pushing another branch).
- The goal is ambiguous in a way that changes the result.
- Another PR makes this one obsolete.

Decide everything else yourself with sensible defaults and list those decisions in the report. If no question tool is available or returns no answer, take the safe path: leave the PR open and unmerged, and start your final message with the question.
