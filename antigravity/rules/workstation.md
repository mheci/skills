---
trigger: always_on
description: "Where new projects live, which tools check JS/TS and Python code, and how to source current facts."
---

# Workstation policy

## Projects

- Place every new project you create in `~/Vibes/<project_name>`, so all work stays contained and organized under one root. Do not create projects elsewhere unless the user explicitly asks for that location.

## Checks

- For JS/TS code, always use bun for code checks: `bun <script>`, `bun test`, `bun run <task>`, and `bunx <package>`. Fall back to `node`, `npm`, or `npx` only when `bun` is not installed or the project requires Node.
- For Python, use ruff for code checks: `ruff check` (lint and syntax), `ruff format --check` (formatting), and `ruff check --fix` for safe fixes. Fall back to `python -m py_compile` only when `ruff` is not installed.

## Documentation and recency

Facts have versions. Before you state a version, API, flag, policy, price, compatibility rule, or "current" behaviour — and before you write code against an SDK — check the current primary source: official documentation, release notes, changelog, or the project wiki.

- **Prefer the latest stable release and the current docs** over the version you remember. If the page shows a last-updated date, note it.
- **Prefer primary sources** — vendor docs, release notes, RFCs, official wikis — over blog posts, summaries and search snippets.
- **For time-sensitive facts, search with the current year and open the page.** Do not trust the snippet.
- **Cite the source and the date checked** in the answer. If you cannot verify, say "unverified" and name what you would check.
- **When a repo document disagrees with a newer primary source**, trust the source and update the repo document, noting the date.
- **Never present a remembered version as current.** Any version claim needs an "as of `<date>`".

## Verification

Do not claim a command ran, a test passed or a build works unless a tool actually ran it. Give the exact command and the output you saw; otherwise give a verification request with the steps and what to paste back.
