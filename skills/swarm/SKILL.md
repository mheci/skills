---
name: swarm
description: "Fan out N parallel workers, drain them, and return one report. Use for @swarm, 'swarm this', or parallel coverage, races, gauntlets, and exploration."
disable-model-invocation: true
---

# Swarm

## Start

Open a todolist with one entry per phase before launching anything.

1. Frame
2. Fan out
3. Aggregate
4. Report

## Phase A: Frame

1. State the done predicate and the artifact or report the swarm must return.
2. Map the safe parallel set first: a slice joins this wave only when no other slice writes a file it writes or reads (read-only slices may share files) and it needs no earlier slice's output. Choose the shape. Partition into those slices, race N workers on identical briefs, or mix both. Dependency and write overlap set the wave's size, not a headcount. For a race or mixed shape, declare `first pass`, `rank all`, or `best-of` before spawning.
3. Pick the worker model from the `swarm workers` line in `~/.config/opencode/pstack-models.md`. If the file or that line is missing, or the value is `auto` or `inherit-parent`, omit `model` so the workers inherit the parent. Enumerate configured models with the native `models` tool (`tools.opencode.models` inside `execute`) or `opencode models`; never guess an ID. If the subagent tool rejects a model, omit `model` and say so. For a model race, name each arm's model up front. Pick each subagent's reasoning effort per the Subagents section of the **poteto-mode** skill.
4. Give each worker its own writable output when it writes. When workers verify or measure commits, each brief names the exact SHAs. A measurement brief also names the method (sample count, what one sample is, order). The worker records both in its result.

## Phase B: Fan out

Spawn all N workers in one message with `agent: "general"`, `background: true`, and the step 3 model, left unset for `auto` or `inherit-parent`. Give each worker its own worktree or output path. Use `agent: "explore"` for a read-only coverage slice.

When a worker must start from a non-default branch, check that branch out in the worker's own worktree and name the worktree path in its brief.

**OpenCode.** These spawns use the native `subagent` tool. Workers run locally, so isolate each writer with its own worktree or output path. Keep the brief and the model. Drop parameters the tool does not have. If no subagent is available, run the workers yourself, one after another.

Every brief stands alone. Include the goal, scope, exact slice or race arm, how to verify, and what to report. Reports use `PASS`, `ISSUES`, or `BLOCKED` with evidence. A worker that can prove a defect reports `ISSUES` and lists every issue it can prove, not only the first.

If a worker drops out, proceed with N-1 and note it.

## Phase C: Aggregate

Read the terminal results. Drop a result that does not record the SHAs and method its brief names, and respawn that worker once. After a second miss, record a gap. A gap does not count as a pass. For coverage, every required slice needs a result. For a race, apply the selection rule declared up front. Use first pass, rank all, or best-of. Do not paste raw worker dumps.

## Phase D: Report

Return one consolidated in-chat report with a result table, issue one-liners, gaps or dropouts, and the race rule when used.
