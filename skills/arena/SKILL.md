---
name: arena
description: "Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for @arena, 'arena this', 'throw it in the arena', or when one attempt at a non-trivial artifact would lock in the wrong shape."
disable-model-invocation: true
---

# Arena

Open a todolist with one entry per phase (Frame, Fan out, Cross-judge, Pick, Graft, Verify) before launching anything.

## Phase A: Frame

Every candidate gets the same prompt, so the prompt is the contract.

1. State the artifact each candidate is producing.
2. Derive the rubric, 3-6 concrete gradeable criteria for what success looks like on *this* task. It is the picker's tool in Phase D. Candidates only see the task.
3. Pick the runners from the `arena runners` line in `~/.config/opencode/pstack-models.md`. If the file or that line is missing, or the entry is `auto` or `inherit-parent`, omit `model` so the runner inherits the parent. Enumerate configured models with the native `models` tool (`tools.opencode.models` inside `execute`) or `opencode models`; never guess an ID. If the sheet names a model that is not configured, or the subagent tool rejects it, omit `model` for that seat and say so. When only one model is configured, run every seat on it and state that model diversity was not established. Spawn more runners when the arena covers multiple design directions. Use the same model N times when the work is generation-bound rather than judgment-sensitive. Pick each subagent's reasoning effort per the Subagents section of the **poteto-mode** skill.
4. Give each candidate its own output location (a git worktree where possible, otherwise a fresh directory under `%LOCALAPPDATA%\opencode\temp\arena-<slug>\candidate-<n>\` on Windows or `$TMPDIR@arena-<slug>/candidate-<n>/` elsewhere), per the **separate-before-serializing-shared-state** principle (`../poteto-mode/references/principles.md`).

## Phase B: Fan out

Spawn all N subagents in one message with `background: true`, each with the task, the path to the shared grounding, its own output path, and instructions to produce the artifact and a short rationale naming the alternatives it considered and what it rejected. Each call is a `subagent` call with `agent: "general"`.

If a candidate produces no output, proceed with N-1 and note the dropout.

## Phase C: Cross-judge

After all Phase B candidates complete, choose a judge model from the `arena cross-judge pool` line in `~/.config/opencode/pstack-models.md`. If the file or that line is missing, or every entry is `auto` or `inherit-parent`, skip the separate judge, pick the base yourself in Phase D, and say so. Enumerate configured models with the native `models` tool (`tools.opencode.models` inside `execute`) or `opencode models`; never guess an ID. Spawn one readonly judge subagent with `agent: "explore"` and `background: true`. The judge sees the rubric and the candidates by path label, scores each criterion, and recommends a base with rationale. It runs in parallel with your reading in Phase D. Don't spawn it while candidates are still writing. When only one model is configured, state that the judge is not model-diverse.

## Phase D: Pick a base

Read every candidate end to end before picking. Score each against the rubric criterion by criterion, not on holistic feel, and compare with the cross-judge when Phase C ran one. Agreement on the base confirms the pick. Disagreement means one of you is biased or the rubric was ambiguous. Read both rationales before deciding.

Pick the base a future maintainer can extend most easily without breaking invariants. When two feel tied, prefer the cleaner boundary or smaller API, per the Laziness Protocol.

## Phase E: Graft

Walk each losing candidate once more for what is worth porting into the base, usually one or two things per candidate, not most of it. Fold each graft in by hand, per the **redesign-from-first-principles** principle (`../poteto-mode/references/principles.md`), so the result stays coherent under one mental model. Don't paste mechanically.

If the candidates converge on one shape, that is strong agreement. Note it and ship the consensus shape. No graft is needed. If they wildly diverge, Phase A was under-specified. Reframe and re-run rather than averaging the divergence.

## Phase F: Verify

Verify the synthesized artifact like any other output, per the **prove-it-works** principle (`../poteto-mode/references/principles.md`). If verification finds a problem the arena missed, either Phase A was wrong (re-frame and re-run) or a candidate caught it and you missed the graft (go back to Phase E). Don't paper over it.

## Outputs

One synthesized artifact, with a short synthesis note alongside naming the base and why, the cross-judge's verdict or that Phase C skipped the judge, each graft with its source candidate, what was rejected and why, any convergence or dropouts, and the verification result.
