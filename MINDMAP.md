# Skill Mind Map & Routing Guide

A complete decision map for the skill ecosystem bootstrapped by `mheci/skills` (OpenCode, Codex, and Antigravity): 7 local curated skills in `skills/`, upstream packs installed via `npx skills` (`tstack`, `pstack`, `mattpocock/skills`, `Game Studios`, `android/skills`, plus optional web/mobile packs in `skills-manifest.json`), and global instructions (`AGENTS.md` + `refs/`).

> **Rule of thumb:** Everyday small-to-medium work needs no skill at all. Your always-on `AGENTS.md` (with on-demand `refs/`) already enforces inbox silence, `~/Projects` + linked worktrees, `bun`/`ruff`/`ty` checks, blast-radius proof, hard-number benchmarks, zero-silencing, and primary-source recency. Reach for a skill when you want a specific protocol, interview, review, or multi-agent workflow.

---

## 1. Master Decision Map

```mermaid
flowchart TD
    Start["What do you need right now?"]

    Start --> Understand["A. Understand, Research & Catch Up"]
    Start --> Design["B. Scope, Interview & Architecture"]
    Start --> Build["C. Build & Execute"]
    Start --> UI["D. UI & Visual Design"]
    Start --> Verify["E. Verify, Benchmark & Review"]
    Start --> Ship["F. PRs, Handoffs & Shipping"]
    Start --> Prose["G. Prose & Agent Docs"]
    Start --> Meta["H. Improve Agents & Skills"]

    Understand --> U1["how / why / teach / research"]
    Understand --> U2["bro / in-your-own-words"]
    Understand --> U3["ketchup / recall / you-should-know"]

    Design --> D1["sharpen / to-questionnaire"]
    Design --> D2["grilling (+ with-docs mode)"]
    Design --> D3["domain-modeling (glossary & ADRs)"]
    Design --> D4["codebase-design / improve-codebase-architecture"]
    Design --> D5["architect / arena / figure-it-out"]

    Build --> B1["poteto-mode (23 playbooks + 24 principles)"]
    Build --> B2["tdd / typescript-best-practices"]
    Build --> B3["swarm (parallel slices / races)"]
    Build --> B4["full-send (+ no-merge / full stop)"]
    Build --> B5["android-cli / mcp-builder / wizard"]

    UI --> UI1["awesome-design-md (match known brand)"]
    UI --> UI2["ui-ux-pro-max (design system + stack)"]
    UI --> UI3["frontend-design (bespoke aesthetic craft)"]

    Verify --> V1["blast-radius (what could this break?)"]
    Verify --> V2["council (review loop or scored panel)"]
    Verify --> V3["interrogate (adversarial run-proven breaks)"]
    Verify --> V4["no-comments (Comment Sicko audit)"]
    Verify --> V5["benchmark-checklist (vet perf numbers)"]
    Verify --> V6["webapp-testing / create- & maintain-verification-skill"]

    Ship --> S1["file-pr / babysit-pr / leaving-pr-comments"]
    Ship --> S2["modernize (audit & rebase stale PR)"]
    Ship --> S3["takeover (inherit PR/branch + credit)"]
    Ship --> S4["handoff (compact session for next agent)"]
    Ship --> S5["show-me-your-work (TSV decision trail)"]

    Prose --> P1["unslop (strip AI tells)"]
    Prose --> P2["technical-writing (Diataxis + STE)"]
    Prose --> P3["writing-for-agents (SKILL.md / AGENTS.md)"]

    Meta --> M1["correct (make repeat mistakes impossible)"]
    Meta --> M2["reflect (route session lessons to skills)"]
    Meta --> M3["automate-me (build personal -mode skill)"]
    Meta --> M4["skill-creator (author / eval skills)"]
    Meta --> M5["setup-pstack (OpenCode per-role models)"]
```

---

## 2. Phase Decision Trees

### A. Design & Architecture: Which skill before writing code?

```mermaid
flowchart TD
    Q1["Is your prompt itself vague or shallow?"]
    Q1 -->|Yes| Sharpen["@sharpen — rewrite prompt deeper, don't execute yet"]
    Q1 -->|No| Q2["Do you have open questions for yourself or someone else?"]
    Q2 -->|Interview me live| Grill["@grilling — relentless design-tree interview (+ with-docs mode)"]
    Q2 -->|Send async to someone else| Quest["to-questionnaire — structured questionnaire for another person"]
    Q2 -->|No| Q3["What kind of design work is this?"]
    Q3 -->|Terminology, Glossary, ADRs| Domain["domain-modeling — GLOSSARY.md & ADRs"]
    Q3 -->|Audit existing repo for shallow modules| Improve["improve-codebase-architecture — visual HTML report + grill"]
    Q3 -->|Design a deep module / seam| Deep["codebase-design — deep-module vocabulary & interfaces"]
    Q3 -->|Sketch types & signatures before coding| Arch["@architect — types & module boundaries first"]
    Q3 -->|Competing prototypes / novel shape| Arena["@arena — N parallel candidates, cross-judge, graft"]
    Q3 -->|Huge cross-cutting migration| FIO["@figure-it-out — design bespoke auditable playbook"]
    Q3 -->|Straightforward change| Direct["Just build it (always-on Ponytail handles minimalism)"]
```

### B. Code Review & Verification: Which safety check?

```mermaid
flowchart TD
    R1["What kind of risk are you checking?"]
    R1 -->|Small diff, worried about ripple effects| BR["@blast-radius — trace callers & prove safety with real code"]
    R1 -->|Want iterative fix loop before PR| Loop["@council (iterative loop mode) — 1 reviewer, up to 3 rounds"]
    R1 -->|Want multi-perspective scored audit| Panel["@council (scored panel mode) — 2-3 delegates, X/10 table"]
    R1 -->|High-stakes change, try to actually break it| Inter["@interrogate — adversaries prove bugs with failing runs"]
    R1 -->|Before commit/review, strip noisy comments| NoC["@no-comments — spawns Comment Sicko + root-cause fixes"]
    R1 -->|Reporting a speedup or perf number| Bench["@benchmark-checklist — vet limiter, tuning, repeatability"]
    R1 -->|Need live browser/app verification| Web["webapp-testing (Playwright) or @create-verification-skill"]
```

### C. UI & Frontend: Which design skill?

```mermaid
flowchart TD
    U1["Do you want to match a specific known brand (Stripe, Linear, Notion, Vercel...)?"]
    U1 -->|Yes| ADM["awesome-design-md — copy brand DESIGN.md & build against it"]
    U1 -->|No| U2["Do you need a structured design system, palette/font database, charts, or stack-specific rules?"]
    U2 -->|Yes| UPM["ui-ux-pro-max — 80 styles, 192 palettes, 74 font pairings, 22 stacks"]
    U2 -->|No, bespoke creative direction / landing page / artful UI| FD["frontend-design — intentional aesthetic craft, anti-template defaults"]
```

### D. Execution & Autonomy: How heavy should the run be?

```mermaid
flowchart TD
    E1["How big and autonomous is the task?"]
    E1 -->|Small/medium, interactive| Plain["No skill needed (AGENTS.md + refs/ already handle defaults)"]
    E1 -->|Bug/feature with cheap local test target| TDD["@tdd — red-green-refactor"]
    E1 -->|Human-only setup, credentials, or cutover| Wiz["wizard — interactive bash script guiding the human step-by-step"]
    E1 -->|Independent parallel slices or worker race| Swarm["@swarm — fan out N workers, drain, one report"]
    E1 -->|Walk away: finish, review, open & babysit PR| FS["@full-send (merges when green) or @full-send --no-merge / full stop (stops at gate)"]
    E1 -->|Heavy multi-step rigor with playbooks + principles| PM["@poteto-mode — matches 1 of 23 playbooks + references/principles.md"]
```

---

## 3. "Which One When?" Disambiguation Tables

### Understand, Research & Explain

| Skill | Question it answers | Source of truth | Output |
|---|---|---|---|
| `how` | "How does X work right now? Where should new code live?" | Current codebase (read-only explore) | In-chat architecture walkthrough |
| `why` | "Why was X built this way? Where did this threshold come from?" | Git history, PR discussions, issues | Cited rationale & tradeoffs |
| `teach` | "Help me really understand X plainly." | Runs `how` + `why` and weaves them | Plain-language explanation |
| `research` | "Investigate this external topic/API/library and save findings." | High-trust primary sources & docs | Markdown research file in the repo |
| `bro` | "Restate your last message without jargon." | Previous assistant message only | Plain-English restatement |
| `in-your-own-words` | "Restate my goal before we start." | User's prompt & thread context | Alignment check before coding |

### Architecture & Module Design

| Skill | Focus | Deliverable |
|---|---|---|
| `codebase-design` | Designing deep modules, clean seams, and AI-navigable interfaces | Shared vocabulary & interface recommendations |
| `improve-codebase-architecture` | Auditing an existing codebase for shallow-module refactoring opportunities | Visual HTML report + guided grill on chosen target |
| `architect` | Settling concrete types, signatures, and module structure before coding | Types & module sketch before implementation |
| `domain-modeling` | Sharpening domain concepts, boundaries, and irreversible decisions | `GLOSSARY.md` + `docs/adr/*.md` |
| `arena` | Exploring multiple competing implementations of one brief | N candidates → cross-judge → grafted winner |

### Catch Up & Handoff

| Skill | Scope | Writes code? | Output |
|---|---|---|---|
| `ketchup` | **This chat** since your last message (`@ketchup video` for slide MP4) | No (read-only) | Plain-English delta + decisions waiting on you |
| `recall` | **Across recent chats** (default 7 days) + shared git/PR record | No (read-only) | Capsule + tagged threads + recurring problems + next move |
| `handoff` | **Current chat → next agent** (compacting context before switching sessions) | No (writes handoff doc) | Structured handoff document another agent can pick up |
| `you-should-know` | **This chat** — 1 consequential blind spot you may have missed | No (zero tools) | `learn: none` or 1 short `Heads up` / `You should know` note |
| `takeover` | **In-flight PR, branch, or thread** you're taking over | Yes | Rebases/fixes/ships while preserving original author credit |

### Multi-Agent Review & Parallelism

| Skill | Purpose | Edits code? | Survival / selection rule |
|---|---|---|---|
| `council` | Pre-PR iterative fix loop (1 reviewer) OR scored multi-delegate audit (N reviewers) | Yes (fixes between rounds) | `APPROVE` verdict or X/10 score table |
| `interrogate` | Adversarial red-team trying to break a diff or design | No (report only) | Only findings **proven by an actual failing run** survive |
| `arena` | Competing implementations of the same brief | Yes (synthesizes winner) | Rubric score + cross-judge pick + hand-graft best ideas |
| `swarm` | Fan-out coverage matrix, parallel slices, or worker race | Per slice/brief | Consolidated table (`PASS` / `ISSUES` / `BLOCKED`) |
| `blast-radius` | Fast check of what a small diff could break outside itself | No (runs repros) | Proves safety (or failure) by running real code |

### Autonomy & Shipping

| Skill | Best for | Merges PR? | Overhead |
|---|---|---|---|
| `full-send` | Single task/PR you want finished end-to-end while away | **Yes** (once merge gate passes) | Low-medium |
| `full-send` (no-merge / `full stop`) | Same end-to-end autonomy, WIPs immediately on user pushback | **Never** (disables auto-merge) | Low-medium |
| `poteto-mode` | Complex multi-phase work, stacked PRs, forensics, hillclimbing | Only in `shipping` / `autopilot-full` | High (playbooks + principles) |
| `figure-it-out` | Novel large migration where no standard playbook fits | Depends on designed playbook | High (bespoke playbook + TSV log) |

### Prose, Agent Docs & Meta

| Skill | Target artifact | Use when... |
|---|---|---|
| `unslop` | **Any prose** (replies, PRs, docs, commits) | Stripping AI writing tells from text. |
| `technical-writing` | **Human-facing docs** (RFCs, READMEs, guides) | Applying Diátaxis + Google developer style + STE. |
| `writing-for-agents` | **Agent-facing docs** (`SKILL.md`, `AGENTS.md`, rules) | Writing or editing instructions consumed by LLMs. |
| `correct` | **Target repository** (architecture, types, lint, tests, rules) | Agents keep repeating the same mistake in a codebase. |
| `reflect` | **Existing skills** in your skill folder | End of a session with durable lessons that should update a skill. |
| `automate-me` | **A personal `*-mode` skill** (e.g., `mah-mode`) | Codifying your overall working style from transcripts + interview. |
| `skill-creator` | **Any new or existing skill** (+ evals & benchmarks) | Creating a task-specific skill from scratch or tuning trigger accuracy. |
| `setup-pstack` | **`~/.config/opencode/pstack-models.md`** (OpenCode only) | Setting per-role models and reasoning budgets in OpenCode. |

---

## 4. Always-on instructions vs. on-demand skills

| Layer | OpenCode | Codex | Antigravity | Purpose |
|---|---|---|---|---|
| **Global core** | `~/.config/opencode/AGENTS.md` | `~/.codex/AGENTS.md` | `~/.gemini/config/AGENTS.md` | Linked to `~/.agents/AGENTS.md` via `sync-agents.{sh,ps1}`: inbox silence, autonomy, `~/Projects` + worktrees, leanings, blast-radius, verification, zero-silencing, recency |
| **On-demand refs** | `~/.agents/refs/*.md` | `~/.agents/refs/*.md` | `~/.agents/refs/*.md` | Six disclosed references (`platforms`, `tools`, `verification`, `stack-web-js`, `stack-systems-backend`, `stack-apps-games`) loaded only when their pointer triggers |
| **Tool map** | N/A | N/A | `antigravity/rules/skills-toolmap.md` | Maps OpenCode skill tool names (`subagent`, `question`, `shell`, `todowrite`, `/loop`, `control-ui`) to Antigravity native tools |
| **Custom subagents** | `opencode/agents/{poteto-agent,comment-sicko}.md` | N/A | `antigravity/agents/{poteto-agent,comment-sicko}.md` | Registered delegates for `poteto-mode` and `no-comments` |

---

## 5. Complete Skill Catalog (All 52 Skills)

> **Invocation column:** `explicit` = `disable-model-invocation: true` (call it by name/`@skill`); `auto` = model may auto-load when your request clearly matches its description.

### A. Understand, Research & Catch Up (9)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`how`](skills/how/SKILL.md) | `explicit` | "how does X work", code walkthroughs, placement/layering questions |
| [`why`](skills/why/SKILL.md) | `explicit` | "why does X work this way", design rationale, postmortems, thresholds |
| [`teach`](skills/teach/SKILL.md) | `explicit` | "teach me this", plain-language synthesis combining `how` + `why` |
| [`research`](skills/research/SKILL.md) | `auto` | Investigate a topic against primary sources and save findings as a Markdown file in the repo |
| [`bro`](skills/bro/SKILL.md) | `explicit` | Restate the last message in plain human language, zero jargon |
| [`in-your-own-words`](skills/in-your-own-words/SKILL.md) | `explicit` | Confirm alignment: restate the user's goals and problem before starting |
| [`ketchup`](skills/ketchup/SKILL.md) | `explicit` | Catch up on **this chat** since your last message + waiting decisions (`@ketchup video` for slide MP4) |
| [`recall`](skills/recall/SKILL.md) | `explicit` | Reconstruct recent working context across sessions + git/PR record |
| [`you-should-know`](skills/you-should-know/SKILL.md) | `auto` | Read-only observer surfacing at most 1 consequential thing you may have missed |

### B. Scope, Interview & Architecture (9)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`sharpen`](skills/sharpen/SKILL.md) | `explicit` | Make a prompt deeper (not bigger) before executing it |
| [`grilling`](skills/grilling/SKILL.md) | `auto` | Relentless design-tree interview (`grill me`, or `grill with docs` to write Glossary/ADRs live) |
| [`to-questionnaire`](skills/to-questionnaire/SKILL.md) | `auto` | Turn an open decision you can't answer into a questionnaire for someone else |
| [`domain-modeling`](skills/domain-modeling/SKILL.md) | `auto` | Sharpen terminology, write/edit `GLOSSARY.md`, or author ADRs |
| [`codebase-design`](skills/codebase-design/SKILL.md) | `auto` | Deep-module vocabulary for interface design, seams, testability, and AI-navigability |
| [`improve-codebase-architecture`](skills/improve-codebase-architecture/SKILL.md) | `auto` | Scan a codebase for deepening opportunities, generate visual HTML report, then grill the pick |
| [`architect`](skills/architect/SKILL.md) | `explicit` | Sketch types, signatures, and module boundaries before writing code |
| [`arena`](skills/arena/SKILL.md) | `explicit` | Spawn N competing candidates, cross-judge against rubric, graft best parts |
| [`figure-it-out`](skills/figure-it-out/SKILL.md) | `explicit` | Design a bespoke, auditable playbook for large/novel work when no standard playbook fits |

### C. Build & Execute (8)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`poteto-mode`](skills/poteto-mode/SKILL.md) | `explicit` | Full playbook-driven engineering orchestrator (23 playbooks + 24 consolidated principles) |
| [`tdd`](skills/tdd/SKILL.md) | `explicit` | Test-first implementation when requested or when a cheap local test target exists |
| [`swarm`](skills/swarm/SKILL.md) | `explicit` | Fan out N parallel workers across slices or races, return one consolidated report |
| [`full-send`](skills/full-send/SKILL.md) | `explicit` | Autonomous end-to-end to merged PR (`full send`) or stop at merge gate with WIP-on-pushback (`full stop` / `--no-merge`) |
| [`wizard`](skills/wizard/SKILL.md) | `auto` | Generate an interactive bash wizard for human-only setup, credentials, or cutover steps |
| [`typescript-best-practices`](skills/typescript-best-practices/SKILL.md) | `explicit` | TypeScript conventions when reading/editing `.ts` or `.tsx` files |
| [`android-cli`](skills/android-cli/SKILL.md) | `auto` | Installing and using Google's `android` CLI (AVDs, APKs, SDK, Compose previews) |
| [`mcp-builder`](skills/mcp-builder/SKILL.md) | `auto` | Building MCP servers in Python (FastMCP) or Node/TypeScript (MCP SDK) |

### D. UI, Lifecycle & Visual Design (6)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`awesome-design-md`](skills/awesome-design-md/SKILL.md) | `auto` | Style a UI like a known product (Stripe, Linear, Notion, Vercel...) via `DESIGN.md` |
| [`ui-ux-pro-max`](skills/ui-ux-pro-max/SKILL.md) | `auto` | Data-driven design systems, palettes, typography, charts, and 22-stack UI implementation |
| [`frontend-design`](skills/frontend-design/SKILL.md) | `auto` | Bespoke, high-craft visual direction and intentional UI aesthetics |
| [`onboarding-flows`](skills/onboarding-flows/SKILL.md) | `auto` | First-run onboarding, multi-intent quizzes, personalized plans, permission pre-prompts, Day-1 checklists |
| [`paywall-design`](skills/paywall-design/SKILL.md) | `auto` | Post-onboarding paywalls, contextual gates, trial timelines, comparison tables, store disclosures |
| [`cancel-flows`](skills/cancel-flows/SKILL.md) | `auto` | Subscription management, single-select cancel surveys, pause/downgrade offers, Click-to-Cancel care |

### E. Verify, Benchmark & Review (8)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`blast-radius`](skills/blast-radius/SKILL.md) | `explicit` | Trace what a small diff could break elsewhere and prove safety by running real code |
| [`council`](skills/council/SKILL.md) | `explicit` | Single-reviewer iterative review-fix loop OR multi-delegate scored review panel |
| [`interrogate`](skills/interrogate/SKILL.md) | `explicit` | Adversarial review where only run-proven failures survive (report-only) |
| [`no-comments`](skills/no-comments/SKILL.md) | `explicit` | Spawn `comment-sicko` to strip useless comments/suppressions and fix root causes |
| [`benchmark-checklist`](skills/benchmark-checklist/SKILL.md) | `explicit` | Vet any performance measurement before reporting or acting on it |
| [`webapp-testing`](skills/webapp-testing/SKILL.md) | `auto` | Playwright toolkit for testing local web apps, screenshots, and console logs |
| [`create-verification-skill`](skills/create-verification-skill/SKILL.md) | `explicit` | Generate a project-local skill that drives the app like a real user |
| [`maintain-verification-skill`](skills/maintain-verification-skill/SKILL.md) | `explicit` | Periodic audit keeping a project's verification skill and feature map accurate |

### F. PRs, Handoffs & Shipping (7)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`file-pr`](skills/file-pr/SKILL.md) | `auto` | Open a concise, human-readable PR with Verification section and model attribution |
| [`babysit-pr`](skills/babysit-pr/SKILL.md) | `auto` | Watch an open PR through CI, review bots, and rebases via `scripts/pr-wait` |
| [`leaving-pr-comments`](skills/leaving-pr-comments/SKILL.md) | `auto` | Format and attribute agent-authored GitHub PR comments on the user's behalf |
| [`modernize`](skills/modernize/SKILL.md) | `auto` | Audit a stale PR (`MODERNIZE` / `REWORK` / `CLOSE`) and safely rebase if still valid |
| [`takeover`](skills/takeover/SKILL.md) | `auto` | Inherit an existing PR, branch, or thread and finish it while preserving contributor credit |
| [`handoff`](skills/handoff/SKILL.md) | `auto` | Compact the current conversation into a handoff document for another agent to pick up |
| [`show-me-your-work`](skills/show-me-your-work/SKILL.md) | `explicit` | Maintain a reviewable TSV decision log for long or unattended runs |

### G. Prose & Agent Docs (3)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`unslop`](skills/unslop/SKILL.md) | `explicit` | Strip AI writing tells from replies, docs, PR bodies, and commit messages |
| [`technical-writing`](skills/technical-writing/SKILL.md) | `explicit` | Layered standard (Diátaxis, Google dev style, STE, Global English) for human-facing docs & RFCs |
| [`writing-for-agents`](skills/writing-for-agents/SKILL.md) | `auto` | Write or edit agent-facing documents (`SKILL.md`, `AGENTS.md`, rules) |

### H. Meta: Improve Agents & Skills (5)

| Skill | Invocation | Trigger / When to use |
|---|---|---|
| [`correct`](skills/correct/SKILL.md) | `explicit` | Eliminate repeated agent mistakes structurally (architecture > types > lint > test > docs) |
| [`reflect`](skills/reflect/SKILL.md) | `explicit` | Mine the active session for durable lessons and route edits to existing skills |
| [`automate-me`](skills/automate-me/SKILL.md) | `explicit` | Build or update a personal `*-mode` skill from history + structured interview |
| [`skill-creator`](skills/skill-creator/SKILL.md) | `auto` | Create, optimize, eval, and benchmark skills |
| [`setup-pstack`](skills/setup-pstack/SKILL.md) | `auto` | Configure OpenCode's `~/.config/opencode/pstack-models.md` per-role model map |

---

## 6. Inside `poteto-mode`: Playbooks & Principles

When you invoke `@poteto-mode`, it selects from **23 playbooks** in [`skills/poteto-mode/playbooks/`](skills/poteto-mode/playbooks/) and grounds decisions in **24 consolidated principles** in [`skills/poteto-mode/references/principles.md`](skills/poteto-mode/references/principles.md):

- **Investigate & Diagnose:** `investigation`, `bug-fix`, `perf-issue`, `hillclimb`, `runtime-forensics`, `trace-forensics`
- **Build & Change:** `feature`, `refactoring`, `prototype`, `visual-parity`, `multi-phase-plan`
- **Ship & Maintain PRs:** `opening-a-pr`, `babysit`, `shipping`, `worktree-cleanup`
- **Autonomy & Continuity:** `autonomous-run`, `orchestrate`, `autopilot-full`, `autopilot-stack`, `session-pickup`, `pause-safely`
- **Skills:** `authoring-a-skill`, `eval`

> **Note on standalone vs. `poteto-mode` overlap:** Outside `poteto-mode`, use standalone `file-pr`, `babysit-pr`, `takeover`, `full-send`, and `skill-creator`. Inside an active `@poteto-mode` run, `poteto-mode` routes automatically to its own `playbooks/opening-a-pr.md`, `playbooks/babysit.md`, `playbooks/session-pickup.md`, `playbooks/autonomous-run.md`, and `playbooks/authoring-a-skill.md`.
