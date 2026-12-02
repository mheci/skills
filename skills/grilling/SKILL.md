---
name: grilling
description: Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases.
---

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round, then wait for the user's answers before the next round.

## Use the `question` tool every round

Never ask a grilling question as plain chat text. Every round goes through OpenCode's native `question` tool. One call can carry the whole frontier, so put one question object in the `questions` array per frontier decision. This is mandatory even when a round has a single question.

Each question object:

- `header`: a short label, under 30 characters, naming the decision.
- `question`: the body. Explain the fork, the constraints you already found, and what changes downstream. More than one paragraph is fine.
- `options`: the realistic answers. Put your recommended answer first and end its label with `(Recommended)`. Give each option a one-line `description`. Use 2-5 concrete options, not a vague yes/no when the real choices are richer.
- `multiple: true` only when the decisions are genuinely independent and the user may pick several at once.

Word each question so the recommended option is the answer you would defend. If the user types their own answer instead of picking, take it as the decision and move on.

After the tool returns, restate each settled decision in one line before computing the next frontier. The user's answers reshape the tree: settled decisions push the frontier outward and unblock questions that depended on them.

A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

When a round is large, split it into two `question` calls only if the tool rejects the size. Otherwise keep the round in one call so the user sees the whole frontier together.

## Find facts yourself

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment, look it up with the native tools instead of asking:

- `read` for a known file.
- `grep` and `glob` to find code, symbols, config, or docs.
- `shell` for git history, test output, build state, and command results.
- `webfetch` and `websearch` for external documentation or current facts.
- `subagent({ agent: "explore", background: true, prompt })` to fan out a broad search across the codebase without spending your context window.
- `skill({ id: "<name>" })` when a loaded skill owns the fact-finding method.

**Recency is part of the fact.** For versions, APIs, policies, prices or compatibility, open the current official documentation or release notes and note the date checked. A remembered version is a hypothesis, not a source.

Don't block on a running exploration. A running exploration is an unsettled prerequisite, so only the questions downstream of it wait for the subagent to report. Ask the rest of the frontier now.

The _decisions_ are the user's. Put each one to them with the `question` tool and wait.

## Finish

The session is done when the frontier is empty: every branch of the design tree visited, nothing left silently assumed.

Before you act, call the `question` tool once more with a single confirmation question. Summarize the settled decisions in the question body, offer "Proceed with this understanding (Recommended)" first, and offer "Reopen a decision" second. Do not act on the plan until the user confirms you have reached a shared understanding.
