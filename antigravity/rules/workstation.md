---
trigger: always_on
description: "Where new projects live and which tools check JS/TS and Python code."
---

# Workstation policy

## Projects

- Place every new project you create in `~/Vibes/<project_name>`, so all work stays contained and organized under one root. Do not create projects elsewhere unless the user explicitly asks for that location.

## Checks

- For JS/TS code, always use bun for code checks: `bun <script>`, `bun test`, `bun run <task>`, and `bunx <package>`. Fall back to `node`, `npm`, or `npx` only when `bun` is not installed or the project requires Node.
- For Python, use ruff for code checks: `ruff check` (lint and syntax), `ruff format --check` (formatting), and `ruff check --fix` for safe fixes. Fall back to `python -m py_compile` only when `ruff` is not installed.

> Documentation recency, primary-source citations, and command/test verification rules live in `verify-with-sources.md`.
