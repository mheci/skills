---
name: domain-modeling
description: Build and sharpen a project's domain model. Use when discussing codebase terminology, writing or editing a GLOSSARY.md, or recording or editing an ADR.
---

# Domain Modeling

Actively build and sharpen the project's domain model as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `GLOSSARY.md` for vocabulary is not this skill: that's a one-line habit any skill can do. This skill is for when you're changing the model, not just consuming it.)

## Tools

Use OpenCode's native tools throughout:

- `read`, `grep`, and `glob` to find the current glossary, ADRs, and the code that contradicts a stated term.
- `write` and `edit` to update `GLOSSARY.md` and create ADRs.
- `question` for every challenge that asks the user to choose between terms or confirm a boundary. Put the recommended term first and label it `(Recommended)`. Do not ask in plain chat text.
- `subagent({ agent: "explore", background: true, prompt })` when cross-referencing a large codebase.
- `shell` for git history that explains how a term or decision changed.

For external facts — versions, APIs, standards, policies — use `webfetch` and `websearch`, prefer the current primary source, and note the date checked. A remembered term or version is a hypothesis, not a source.

## File structure

Most repos have a single context:

```
/
├── GLOSSARY.md
├── docs/
│   └── adr/
│       ├── 0001-event-sourced-orders.md
│       └── 0002-postgres-for-write-model.md
└── src/
```

If a `GLOSSARY-MAP.md` exists at the root, the repo has multiple contexts. The map points to where each one lives:

```
/
├── GLOSSARY-MAP.md
├── docs/
│   └── adr/                          ← system-wide decisions
├── src/
│   ├── ordering/
│   │   ├── GLOSSARY.md
│   │   └── docs/adr/                 ← context-specific decisions
│   └── billing/
│       ├── GLOSSARY.md
│       └── docs/adr/
```

Create files lazily: only when you have something to write. If no `GLOSSARY.md` exists, create one when the first term is resolved. If no `docs/adr/` exists, create it when the first ADR is needed.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately with the `question` tool. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?" Offer the two terms as options, recommended first.

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term with the `question` tool. "You're saying 'account': do you mean the Customer or the User? Those are different things." Offer the candidate terms, recommended first.

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees with `grep` and `read`. If you find a contradiction, surface it with the `question` tool: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there with `edit` (or `write` when creating it). Don't batch these up: capture them as they happen. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

`GLOSSARY.md` should be totally devoid of implementation details. Do not treat `GLOSSARY.md` as a spec, a scratch pad, or a repository for implementation decisions. It is a glossary and nothing else.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Use the format in [ADR-FORMAT.md](./ADR-FORMAT.md). Create the file with `write` under `docs/adr/` and number it from the existing files found with `glob`.
