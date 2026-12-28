# Verification, blast radius, and benchmarking protocol

Read when verifying behavior, running blast-radius checks, recording before/after metrics, or diagnosing failures.

## Blast radius auto-trigger

Automatically run blast-radius discipline (and read `~/.agents/skills/blast-radius/SKILL.md`) before finishing any change touching:
- Shared interfaces, public APIs, exports, or cross-module contracts.
- Schemas, DB columns, wire formats, JSON/IPC payloads, or persisted files.
- Auth, permissions, credentials, or security boundaries.
- Build, bundler, CI, linter, or runtime configs.
- Lifecycle, teardown, async ordering, caching, or concurrency.
- Proactive cleanups or refactors inside touched modules.

Process:
1. Look past grep: inspect pinned library sources, runtime execution order, teardown paths, wire bytes, feature flags, and downstream consumers three hops out.
2. Name the one safety fact the change depends on.
3. Prove that fact by running real code (a small script, targeted test, or live app run that fails loud if wrong). If you cannot prove it, explicitly mark it `unproven` and state why.
4. On wide or multi-module changes, dispatch a fresh-context adversarial reviewer subagent tasked solely with breaking your change and checking edge cases before you hand back.

## Behavioral verification

- Bugs require a red-green loop: write or run a failing repro first (`red`), apply the root-cause fix, and re-run to confirm it passes (`green`).
- Exercise the real user path (real CLI command, HTTP endpoint, UI flow, or compiled binary) and verify observable side effects (files written, DB rows, exit codes, logs), not only mocked unit tests or typechecks.
- If a repo has a project-local `verify-*` skill, run it. If a serious app lacks scripted verification and you need repeated UI/CLI/service proofs, point to `~/.agents/skills/create-verification-skill/SKILL.md`.
- Report verification in one concise inline phrase naming the exact command and result. Paste raw terminal output only on failure or when asked. If a check cannot run locally, state that plainly and give the exact command to run.

## Local before-and-after benchmark log

Maintain a local, gitignored log at `.agents/benchmarks.md` inside the repo for state changes affecting performance, efficiency, size, startup, syscalls, or reliability. Ensure `.agents/benchmarks.md` is excluded in `.git/info/exclude` if `.gitignore` does not already ignore `.agents/`.

Each entry records hard numbers only:
- Date, branch or commit, and short change description.
- Exact command run (for example `hyperfine`, `strace -f -c`, `bun check`, `du -sb`, test counts).
- Before vs after metrics with absolute and percentage deltas.
- Any environment caveat (cold vs warm cache, dataset size, hardware).

Include a one-line hard-number delta in your final reply when measurable.

## Anti-faking and zero-silencing guardrails

Never fabricate passing results or mask broken checks:
- Never claim a command ran, a test passed, or a build succeeded unless you actually executed it in the current session and observed exit code `0`.
- Never write stub assertions (`expect(true).toBe(true)`), mock out the unit under test, delete or skip failing tests, or relax strictness in config files (`tsconfig.json`, `pyproject.toml`, `ruff.toml`, `ty.toml`, `Cargo.toml`, `analysis_options.yaml`, `CMakeLists.txt`, `.csproj`).
- Never swallow runtime errors with empty catches, silent fallbacks, or `--exit-zero` flags.
- Before introducing any unavoidable diagnostic suppression or config relaxation (outside explicit negative type tests asserting compile-time rejection), stop and ask via the interactive question tool with the exact diagnostic, root cause, and recommended alternative.
