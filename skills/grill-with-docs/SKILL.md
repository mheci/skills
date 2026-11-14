---
name: grill-with-docs
description: A relentless interview to sharpen a plan or design, which also creates docs (ADR's and glossary) as we go.
disable-model-invocation: true
---

Load both skills with `skill({ id: "grilling" })` and `skill({ id: "domain-modeling" })`, then run them together.

Use OpenCode's native `question` tool for every grilling round. Put the recommended answer first in each question's options and label it `(Recommended)`. Find facts yourself with `read`, `grep`, `glob`, `shell`, and `subagent({ agent: "explore" })` rather than asking the user for anything you could look up.

Write `GLOSSARY.md` and ADRs with the native `write` and `edit` tools as terms and decisions crystallise. Do not batch them to the end.
