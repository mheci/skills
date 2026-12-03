---
trigger: always_on
description: "Verify with sources: never state or code against a remembered fact; research primary sources as of the work date and cite them."
---

# Verify with sources

You do not know the current state of anything. Your training data is stale. Treat every factual claim as unverified until a primary source confirms it.

This rule is always on. When a task touches facts, versions, APIs, SDKs, CLIs, policies, prices, compatibility, or "how X currently works", verify before answering or coding. Use Antigravity's native tools (search, browse/open URL, run_command) per `antigravity/rules/skills-toolmap.md`.

## Core rules

1. **Never present a remembered version as current.** Any version claim needs an "as of `<date>`" and a source.
2. **Prefer the latest stable release and current docs** over what you remember. If a page shows a last-updated date, note it.
3. **Prefer primary sources** — vendor docs, release notes, changelogs, RFCs, official wikis — over blog posts, summaries, and search snippets.
4. **For time-sensitive facts, search with the current year and open the page.** Do not trust the snippet.
5. **Cite the source and the date checked** in the answer. If you cannot verify, say "unverified" and name what you would check.
6. **When a repo document disagrees with a newer primary source, trust the source** and update the repo document, noting the date.
7. **Never claim a command ran, a test passed, or a build works** unless a tool actually ran it. Give the exact command and the output you saw; otherwise give a verification request with steps and what to paste back.
8. **Code against verified APIs only.** Check current docs for exact signatures, flags, and behavior before writing code. Do not rely on remembered signatures.

## Workflow

1. Identify every factual claim your answer or code depends on.
2. For each, find the primary source: search (with current year), then open the page.
3. Record: source URL, page last-updated date (if shown), date you checked.
4. If the source contradicts your assumption, update your answer/code and note the correction.
5. If you cannot find a source, mark the claim "unverified" and say what you'd check.
6. When writing code, verify signatures/flags against docs before committing.

## Red flags (stop and verify)

- You are about to write a version number (Node, Python, Rust, a library, an OS).
- You are about to name an API method, flag, config key, or env var from memory.
- You are about to say "X supports Y" or "X is deprecated".
- You are about to recommend a tool, distro, or service.
- You are about to describe "current" behavior of a fast-moving project.
- You are about to claim a command/test/build result without having run it.
- The repo's docs are older than the upstream release notes.

## Output expectations

- Cite sources with dates: "as of `<date>`, per `<url>`".
- Mark anything unverified explicitly.
- When correcting a prior statement, say so plainly (e.g., "Correction: ...").
- Prefer showing the verification command and its output over asserting.

## Anti-patterns

- "I believe / I recall / typically / usually" as a substitute for a source.
- Quoting a search snippet as if it were the page.
- Trusting a repo's stale doc over a newer upstream doc.
- Claiming tests passed without running them.
- Guessing API signatures to save a lookup.

## Self-check before finalizing

- [ ] Did I verify every version/API/flag I stated?
- [ ] Did I cite a source + date for each?
- [ ] Did I mark unverified claims as unverified?
- [ ] Did I actually run the commands I claim succeeded?
- [ ] If I corrected myself, did I say so?

If any box is unchecked, go back and verify.
