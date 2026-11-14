---
name: grill-me
description: A relentless interview to sharpen a plan or design.
disable-model-invocation: true
---

Load the **grilling** skill with `skill({ id: "grilling" })`, then run it.

Use OpenCode's native `question` tool for every round. Put the recommended answer first in each question's options and label it `(Recommended)`. Find facts yourself with `read`, `grep`, `glob`, `shell`, and `subagent({ agent: "explore" })` rather than asking the user for anything you could look up.
