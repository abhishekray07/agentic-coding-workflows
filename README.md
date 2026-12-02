# Claude Code Workflows

> How the people who **build, ship, and push** AI coding agents actually work. A curated, sourced collection of real agentic-coding workflows, centered on Claude Code.

**Last updated: December 2, 2026.** Every entry was re-checked against the person's own posts, talks, and repos, with dates.

Most "Claude Code tips" posts are written by people who read the docs once. This is the opposite: the documented workflows of the engineers who created Claude Code, ship the most code with coding agents, or named the techniques everyone else copies. Every entry links to the primary source. Nothing here is invented.

Workflows move fast. Several people below changed their approach in 2026 (Boris Cherny dropped Plan mode; Jesse Vincent's two-session method is now automated). Each entry says **as of** when, so you know how fresh it is.

---

## What (almost) everyone converges on

Read 14 independent workflows and the same five ideas keep surfacing:

1. **Write the plan for the agent, not for you.** Specs, plans, and tickets live in files the agent reads (`plan.md`, `specs/*`, `docs/plans/`, HTML specs). Matt Van Horn: "I always make the plan.md. I almost never read it. Plans are for agents." Note that this is not the same as Plan *mode*: Boris and steipete now skip it.
2. **The agent must prove its work.** Tests, types, a browser, a simulator, screenshots, videos. Boris calls self-verification the #1 tip; Lauren Tan reviews *evidence* (videos, screenshots, proofs) before code; Huntley now calls it "loop engineering."
3. **Turn every mistake into automation, not a note.** A lint rule, a CI step, a routine, a skill, an `AGENTS.md` line. Boris: a lint rule or routine means "that class of issue can be fully automated forever." Mitchell calls it harness engineering; Kieran calls it compound engineering.
4. **Earn trust before you go parallel.** Most of them run several agents at once (Mitchell Hashimoto is a notable exception), but only on work they can verify. Lauren Tan: parallelizing agents you don't trust "is a huge waste of tokens." Kent Beck: small verified steps, because trust falls with the square of the change size.
5. **Something other than the author reviews the work.** steipete runs an isolated Codex review before every commit; Lauren Tan has different models critique each other; Boris runs Claude Code Review on every PR; Jesse has a second agent review specs and builds. Human review moves to plans, evidence, and decisions.

The rest is taste. Below is the taste.

---

## Which Claude Code feature for which job

Most of these patterns predate the features. People built them by hand; Claude Code now ships native versions of most of them. Checked against the [docs](https://code.claude.com/docs/en/) and changelog as of v2.1.334 (Dec 1, 2026).

| You want to… | Reach for | How to invoke | Pattern it implements |
|---|---|---|---|
| Stop approving every tool call | **Auto mode** (now the default) | On by default since v2.1.283; `Shift+Tab` cycles auto → Manual → Edit automatically → Plan | Simon's low-risk buckets; steipete's "kick it off and walk away" |
| Plan a risky change before any edits | **Plan mode** | `Shift+Tab` to Plan, or `/plan` | Kieran's "plans are the new code" (Boris now prefers auto mode) |
| Let it run unattended until a condition holds | **`/goal`** + auto mode | `/goal <verifiable condition>` | The Ralph loop, native; Lauren Tan's "done means…" contract |
| Run a side task without flooding context | **Subagents** | Ask Claude to create one, or define it in `.claude/agents/`; `/subtask <task>` forks one with your full conversation | Huntley's "subagents as a scheduler" |
| Hand off several independent tasks and monitor them | **Agent view** *(research preview)* | `claude agents` (each session moves to its own worktree before editing); `/background` detaches the current one | Boris's many sessions; Simon's parallel buckets |
| Coordinate workers that talk to each other | **Agent teams** *(experimental)* | `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`, then ask Claude to form a team | Jesse's old architect + implementer split |
| Let separate sessions share findings | **Cross-session messaging** | Claude uses `SendMessage` / `ListAgents` across local, remote, and cloud sessions | — |
| Run 50–500 agents on an audit, migration, or deep research | **Dynamic workflows** | `ultracode: <task>`, `/deep-research`, `/effort ultracode`, or `claude --effort ultracode`; watch with `/workflows` (on Pro, enable in `/config`) | Boris's long autonomous runs; Kieran's compound engineering at scale |
| Cut round trips when a task needs many tool calls | **Code Mode** *(experimental)* | `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1` (v2.1.323+, terminal only): Claude writes one JavaScript script that calls the tools in a single round trip | Armin's "anything can be a tool"; Pi's Codemode |
| Hand Claude an ongoing stream of related tasks | **Projects** *(public beta)* | Projects sidebar at claude.ai/code or in Desktop; one conversation starts parallel cloud threads | Lauren Tan's coordinator + workers |
| Keep parallel sessions from clobbering each other | **Worktrees**, or **`/batch`** for 5–30 PRs | `claude -w` / `--worktree`; `/batch <change>` | Jesse's worktree per task; Boris's separate checkouts |
| Poll for a change *during* a session | **`/loop`** | `/loop 5m <prompt>`, or `/loop <prompt>` self-paced | Boris's long runs |
| Run recurring work with **no** session open | **Cloud scheduled tasks** (formerly routines) *(research preview)* | `/schedule`: on a cron, an API call, a GitHub event, or once at a set time | Boris's bug-fixing routines; Mitchell's end-of-day agents |
| Make knowledge compound across sessions | **`CLAUDE.md` / `AGENTS.md`** | A file at repo root | Everyone; especially Kieran, Mitchell, and Boris |

**Coordinating many agents** comes down to three questions ([official guide](https://code.claude.com/docs/en/agents)): *who coordinates* (you → agent view or Projects · Claude in one chat → subagents · a lead → agent teams · a script → dynamic workflows), *do the workers talk to each other* (agent teams, or any sessions you run via cross-session messaging), and *do they touch the same files* (if so, isolate them with worktrees).

> **Status, Dec 2026:** Plan mode, auto mode, `/goal`, `/loop`, subagents, and worktrees are stable. Agent view and cloud scheduled tasks are research preview; agent teams and Code Mode are experimental; Projects is public beta. **Removed:** ultraplan (v2.1.222) and the `/agents` setup wizard (v2.1.198). Running many agents multiplies token use.

---

## Web vs CLI vs Desktop, and steering from your phone

Same engine everywhere. The surface decides **where the work runs** and **where you drive it from**.

| Surface | Runs on | Reach for it when |
|---|---|---|
| **CLI** (terminal) | your machine | The default for serious work: full feature set, your tools and MCP servers, scripting, the [Agent SDK](https://code.claude.com/docs/en/headless), and Code Mode |
| **Desktop app** | your machine | Visual diff review, parallel sessions with git isolation, app previews, Projects |
| **Cloud sessions** ([claude.ai/code](https://claude.ai/code)) | Anthropic's cloud | Long tasks that should keep going after you close the laptop, a repo you haven't cloned, or many runs in parallel |
| **Mobile** (Claude app) | cloud, or your machine via Remote Control | Start and steer tasks on the go |
| **VS Code / JetBrains** | your machine | Inline diffs and editor context without leaving your IDE |

### Working away from your terminal

- **Remote Control**: the session **runs on your machine** (files, MCP servers, and tools all available); the web or phone is just a window into it. Start with `claude remote-control` (shows a QR code), `claude --remote-control` (`--rc`), or `/remote-control` (`/rc`) inside a session. `/config` has two push options: *Push when Claude decides* and *Push when actions required*. Matt Van Horn sets `remoteControlAtStartup: true` so every session is reachable from his phone. *All paid plans; Team and Enterprise need an Owner to turn it on.* [Docs](https://code.claude.com/docs/en/remote-control)
- **Cloud sessions**: the session **runs in Anthropic's cloud** and keeps going after you disconnect. Launch from the browser, or from the CLI with `claude --cloud "Fix the auth bug in src/auth/login.ts"` (`--remote` still works but is deprecated). If your repo has no GitHub remote, the CLI uploads it. Pull a session back to your terminal with `--teleport`; in Desktop, use **Continue in cloud** to go the other way. A cloud session can also use a folder on your machine through Claude Desktop. [Docs](https://code.claude.com/docs/en/claude-code-on-the-web)
- **Dispatch** is being retired and isn't available to new users.

> ⚠️ Don't confuse `--cloud` (creates a **cloud** session) with `--remote-control` (opens a **local** session for remote viewing). Remote Control needs the local `claude` process to stay running.

### Which surface, given the situation

| Situation | Use |
|---|---|
| Needs my local env, tools, scripting, the Agent SDK, or Code Mode | **CLI** |
| Sensitive code that must stay on my machine | **CLI** or **Remote Control** (both run locally), not cloud sessions |
| Should keep running while my laptop is closed | **Cloud session** |
| A repo I haven't cloned, zero setup | **Cloud session** |
| Kick it off locally, then steer and approve from my phone | **Remote Control** + the mobile app |
| Many independent tasks in parallel | several `claude --cloud "…"` sessions, **Projects**, or **agent view** locally |
| Plan carefully, then offload the grind | Plan mode, then `claude --cloud "execute the plan"` |

**How the practitioners use this:** Boris says he now does most of his coding from his phone and runs long jobs in cloud sessions so he can close the laptop. Simon Willison ran a full sqlite-utils release review from Claude Code on the web on his iPhone. Matt Van Horn steers every session from his phone with Remote Control.

---

## The practitioners

| # | Who | Known for | Signature move (as of) |
|---|-----|-----------|------------------------|
| 1 | [Boris Cherny](#1-boris-cherny) | Creator of Claude Code (Anthropic) | Auto mode, long runs, routines that fix bugs before he sees them (Aug 2026) |
| 2 | [Thariq Shihipar](#2-thariq-shihipar) | Formerly Claude Code team; now OpenAI | Plans, specs, and PR explainers as HTML (Sep 2026) |
| 3 | [Simon Willison](#3-simon-willison) | Co-creator of Django | Confidently instruct, confidently verify (Aug 2026) |
| 4 | [Peter Steinberger](#4-peter-steinberger-steipete) | Creator of OpenClaw; now OpenAI | Claude plans, Codex builds and reviews every commit (Nov 2026) |
| 5 | [Geoffrey Huntley](#5-geoffrey-huntley) | Inventor of the Ralph loop | Loop engineering: put the whole system under test (Oct 2026) |
| 6 | [Matt Pocock](#6-matt-pocock) | `mattpocock/skills` (337k★) | Grill first, then spec → tickets → implement (Oct 2026) |
| 7 | [Jesse Vincent](#7-jesse-vincent) | Creator of Superpowers (331k★) | Install a process, not prompts (Nov 2026) |
| 8 | [Armin Ronacher](#8-armin-ronacher) | Creator of Flask; founder of Earendil; works on Pi | Make the bad state impossible (Oct 2026) |
| 9 | [Kent Beck](#9-kent-beck) | Creator of TDD & XP | Small, test-verified steps; trust is the bottleneck (Oct 2026) |
| 10 | [Mitchell Hashimoto](#10-mitchell-hashimoto) | Creator of HashiCorp & Ghostty | Harness engineering (Feb 2026) |
| 11 | [Kieran Klaassen](#11-kieran-klaassen) | GM of Cora (Every) | Compound engineering (Nov 2026) |
| 12 | [Matt Van Horn](#12-matt-van-horn) | `last30days` (79k★) | "Claude as the brain, Codex as the muscle" (Oct 2026) |
| 13 | [Lauren Tan (poteto)](#13-lauren-tan-poteto) | React Compiler core team; creator of pstack | Earn trust before you parallelize (Nov 2026) |
| 14 | [Garry Tan](#14-garry-tan) | CEO of Y Combinator; gstack (143k★) | Thin harness, fat skills (Apr 2026) |

Several people here now work mainly in Codex, Cursor, or their own harness. They're included because their workflows are documented, distinctive, and transfer to Claude Code. Copy-paste prompts, hooks, and scripts live in [`/artifacts`](./artifacts). Star counts checked Dec 2, 2026.

---

### 1. Boris Cherny
**Creator of Claude Code · Anthropic**

**Signature move (as of Aug 2026):** Run in **auto mode instead of Plan mode**, let Claude work for hours, and turn every recurring chore into a routine that runs without him.

- **Dropped Plan mode.** His June 2026 talk with Cat Wu covers "why I use auto mode instead of plan mode, how routines fix bugs before I see them, why I do most of my coding from my phone now." ([X, Jun 8 2026](https://x.com/bcherny/status/2064034799711588805))
- **Five tips for long autonomous runs:** auto mode, dynamic workflows, `/goal` or `/loop`, cloud sessions so he can close the laptop, and end-to-end self-checks (Claude in Chrome for web, a simulator MCP for mobile). ([X, Jun 8 2026](https://x.com/bcherny/status/2063792263067754658))
- **Routines that maintain the apps,** posting to a Slack channel: a crash fuzzer, a duplicate-code unifier, a dead-code remover, and an "abstraction police." Result: "388 PRs across our repos, 180 of which we merged after Claude Code Review + human review." ([X, Aug 13 2026](https://x.com/bcherny/status/2088014489438621990))
- **Claude Code Review on every PR:** it "runs on all of my PRs, and catches almost every bug." ([X, Oct 16 2026](https://x.com/bcherny/status/2111158313463525518))
- **Still true from his January setup:** a git-tracked team `CLAUDE.md` (~2.5k tokens) that collects mistakes; daily slash commands like `/commit-push-pr`; a format hook; and a feedback loop so Claude verifies its own work, which he says improves quality 2–3×. ([X thread, Jan 2026](https://x.com/bcherny/status/2007179832300581177) · [InfoQ, Jan 2026](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/))

> "If Claude instead writes a lint rule, CI step, or routine, that class of issue can be fully automated forever." ([X, Jul 15 2026](https://x.com/bcherny/status/2077460395279692197))

**Artifacts (Jan 2026 setup):** [PostToolUse format hook](./artifacts/boris-cherny-format-hook.json) · [`/commit-push-pr`](./artifacts/boris-cherny-commit-push-pr.md)

---

### 2. Thariq Shihipar
**Formerly Claude Code team at Anthropic · now at OpenAI**

**Signature move (as of Sep 2026):** Have the agent write **plans, specs, PR explainers, and throwaway editors as HTML files**, not Markdown. You open them in a browser, and they can hold mockups and real layout.

- The prompt is simple: *"Create an HTML file with a plan. Help me visualize. Include excerpts, mockups, code, whatever is needed to give me maximum context."* ([Lenny's Newsletter, May 18 2026](https://www.lennysnewsletter.com/p/how-i-ai-html-is-the-new-markdown))
- Builds **a web of HTML files**: explorations, then mockups, then an implementation plan, then a fresh session that implements from those files. The same files feed the verification agent. "I attach a HTML code explainer to every PR I make now." ([X, May 8 2026](https://x.com/trq212/status/2052809885763747935))
- **Throwaway editors:** "The trick is always to end with an export: a 'copy as JSON' or 'copy as prompt' button." (same post)
- **Effort loop:** "I'm now running a loop of getting the model to interview me then implementing on low/medium effort, reviewing what it built, and then running verification on high effort." ([X, Sep 25 2026](https://x.com/trq212/status/2103576349499855160))

> "reducing and planning for your unknowns is the skill of agentic coding" ([X, Jul 3 2026](https://x.com/trq212/status/2073100352921215386))

**Artifact:** [HTML-spec prompt](./artifacts/thariq-shihipar-html-spec-prompt.md)

---

### 3. Simon Willison
**Co-creator of Django · the agentic-coding chronicler**

**Signature move (as of Aug 2026):** **Agentic engineering.** Instruct the agent with confidence, then verify with confidence. Line-by-line review is no longer the core of the job.

- "I'm not reviewing every line of code that they write anymore, even for my production level stuff." He treats agent output like another team's service: read the docs, check the tests, then use it. ([May 6 2026](https://simonwillison.net/2026/May/6/vibe-coding-and-agentic-engineering/))
- **From his phone:** he ran the sqlite-utils 4.0 release-candidate review through Claude Code on the web on his iPhone: 37 prompts, 34 commits, about $149. He did the final review on GitHub from his laptop. ([Jul 5 2026](https://simonwillison.net/2026/Jul/5/sqlite-utils-fable/))
- **Security first:** he is skeptical of auto mode's prompt-injection protection and prefers agents that simply lack access to harmful data and tools. ([Aug 8 2026](https://simonwillison.net/2026/Aug/8/auto-mode/)) He also describes running agent code in an **external sandbox**. ([Nov 17 2026](https://simonwillison.net/2026/Nov/17/external-sandboxes-for-coding-agents/))
- **A living guide:** [Agentic Engineering Patterns](https://simonwillison.net/guides/agentic-engineering-patterns/): red/green TDD, "first run the tests," subagents, and more.
- **Still useful (Oct 2025):** four kinds of task, sorted by risk. Research/proof of concept, "how does this work?", and small maintenance run fine in parallel. Carefully specified work gets his full review, because "I can only focus on reviewing and landing one significant change at a time." ([Oct 5 2025](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/))

> "The key skill required to make productive use of coding agents is being able to confidently instruct them on how to make changes and then confidently verify that those changes have been applied in the correct way." ([Aug 22 2026](https://simonwillison.net/2026/Aug/22/more-than-just-code-review/))

**Artifact (Oct 2025):** [Parallel task-risk buckets](./artifacts/simon-willison-task-buckets.md)

---

### 4. Peter Steinberger (steipete)
**Creator of OpenClaw · founder of PSPDFKit · at OpenAI since Feb 2026**

**Signature move (as of Nov 2026):** Plan with the agent, then hand the hands-on work to Codex workers running in parallel, and stop reading the code.

- **5–10 agents at once.** He plans, kicks a task off, and moves on. About 6,600 commits in January 2026, solo. ([Pragmatic Engineer, Jan 28 2026](https://newsletter.pragmaticengineer.com/p/the-creator-of-clawd-i-ship-code))
- **Claude orchestrates, Codex executes.** His `codex-first` skill routes building, refactoring, tests, and fixes to Codex; Claude keeps the spec, the judgment calls, and the final checks. ([agent-scripts, updated Nov 2026](https://github.com/steipete/agent-scripts/blob/main/skills/codex-first/SKILL.md))
- **A review before every commit:** his rules say to run an isolated Codex review "Before every commit/land … until no accepted/actionable finding." ([AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD))
- **No plan mode by default:** "Create or enter a plan only when the user explicitly asks for one; otherwise proceed directly." (same file)
- **"PRs are prompt requests,"** and **local CI beats remote CI.** Agents verify their own work locally instead of waiting on a pipeline. ([Pragmatic Engineer](https://newsletter.pragmaticengineer.com/p/the-creator-of-clawd-i-ship-code))

> "From the commits, it might appear like it's a company. But it's not." ([Pragmatic Engineer, Jan 2026](https://newsletter.pragmaticengineer.com/p/the-creator-of-clawd-i-ship-code))

---

### 5. Geoffrey Huntley
**Inventor of the Ralph technique · now at Antithesis**

**Signature move (as of Oct 2026):** Run the agent in a dead-simple loop, one task per iteration, and steer it with feedback from a system that's fully under test. He now calls Ralph "the technique loop engineering grew out of."

```bash
while :; do cat PROMPT.md | claude-code ; done
```

- **One thing per loop.** Specs live in `specs/*`; a `fix_plan.md` TODO he watches closely and deletes often; `AGENT.md` gets updated when the loop learns the right command. ([Ralph](https://ghuntley.com/ralph/))
- **Subagents as a scheduler:** as many as you like for search, but "only 1 subagent for build/tests." "Don't assume not implemented": search first. (same post)
- **Drop the scaffolding:** "There's no place in the world now for a software engineer who types code by hand." His summary: delete your skill packs, put the whole system under test. ([Oct 13 2026](https://ghuntley.com/agency/))
- **Tools over skills:** build a good CLI and tune its `--help` until a model finishes the task in the fewest tool calls. "You are S-tier once you can do a prompt like this without any skills or MCP." ([Oct 9 2026](https://ghuntley.com/tier/))
- He has said the official Claude Code Ralph plugin "isn't it." ([Ralph](https://ghuntley.com/ralph/)) The native equivalent is `/goal` + auto mode.

> "the technique is deterministically bad in an undeterministic world." ([Ralph](https://ghuntley.com/ralph/))

**Artifact:** [The Ralph loop](./artifacts/geoffrey-huntley-ralph-loop.sh)

---

### 6. Matt Pocock
**TypeScript educator · [`mattpocock/skills`](https://github.com/mattpocock/skills) (337k★)**

**Signature move (as of Oct 2026):** Before any change, run a **grilling session**: the agent interviews *you* until you're aligned. Then turn the result into a spec and tickets.

He organizes his skills around four failure modes ([repo README, v1.3.2, Oct 2026](https://github.com/mattpocock/skills)):
1. *Agent did the wrong thing* → **`/grill-me`** (non-code) or **`/grill-with-docs`** (code). For work too big for one session, **`/wayfinder`** maps it into decision tickets. ([AI Hero, Jul 2026](https://www.aihero.dev/skills-wayfinder))
2. *Agent too verbose* → a **`GLOSSARY.md`** shared language (renamed from `CONTEXT.md` in Sep 2026), plus **`/wait-what`** to re-explain a message in plain words.
3. *Code doesn't work* → **`/tdd`** (red-green-refactor) and **`/diagnosing-bugs`** (formerly `/diagnose`).
4. *Ball of mud* → **`/improve-codebase-architecture`** every few days, now with a visual HTML report.

The full pipeline: `/to-spec` → `/to-tickets` → `/implement` (driving `/tdd`) → a two-part `/code-review` by parallel subagents → `/retro`. `/handoff` passes context to a fresh session.

> "My agent skills that I use every day to do real engineering - not vibe coding." ([repo README](https://github.com/mattpocock/skills))

---

### 7. Jesse Vincent
**Creator of [Superpowers](https://github.com/obra/superpowers) (331k★)**

**Signature move (as of Nov 2026):** **Install a process, not prompts.** Superpowers skills fire on their own: brainstorm → worktree → plan → subagent execution with review → finish the branch. His 2025 two-session "architect + implementer" method is now automated inside it.

- **Seven skills in order:** brainstorming, using-git-worktrees, writing-plans, subagent-driven-development (or executing-plans), TDD, requesting-code-review, finishing-a-development-branch. No slash commands needed. ([README](https://github.com/obra/superpowers))
- **Two ways to run a plan:** each task to a fresh subagent, or inline in the main session, which is "about twice as fast and half as expensive." Builds without Superpowers were "significantly buggier." ([Superpowers 6.4, Sep 21 2026](https://blog.fsck.com/2026/09/21/superpowers-6.4/))
- He says he hasn't written code by hand since Oct 9, 2025. ([What a year, Oct 9 2026](https://blog.fsck.com/2026/10/09/what-a-year/))
- **An agent in the loop instead of him:** Claude Code asks another agent to review specs and test builds, so runs continue overnight. ([Jul 5 2026](https://blog.fsck.com/2026/07/05/new-patterns/))
- **Toolsmith:** tool-building goes to a dedicated subagent that keeps a git catalog of tools. ([Nov 17 2026](https://blog.fsck.com/2026/11/17/toolsmith/))

> "But good process management and guidance still gets a better end result than just letting the model do its thing without supervision." ([Oct 9 2026](https://blog.fsck.com/2026/10/09/what-a-year/))

**Artifacts (his manual Sept 2025 method, before the plugin):** [brainstorm prompt](./artifacts/jesse-vincent-brainstorm-prompt.md) · [planning prompt](./artifacts/jesse-vincent-planning-prompt.md) · ["should we hire this reviewer?"](./artifacts/jesse-vincent-coderabbit-reviewer.md)

---

### 8. Armin Ronacher
**Creator of Flask & Jinja · founder of Earendil · works on Pi (created by Mario Zechner)**

**Signature move (as of Oct 2026):** Several agents each verify an issue for themselves, under one hard rule: **make the bad state impossible**, don't handle it.

- **Builds Pi with Pi.** Two committed prompts: `/is` analyzes an issue ("Do not trust analysis written in the issue. Independently verify behavior and derive your own analysis from the code and execution path.") and `/wr` wraps up (changelog, issue comment, commit only the files touched, push). Several windows at once, each reproducing a different issue. ([May 24 2026](https://lucumr.pocoo.org/2026/5/24/pi-oss/))
- **Loops have limits:** good for porting, performance tuning, security scans, and research; not yet for "lasting code," because models add "fallbacks instead of making bad states impossible." ([Jun 23 2026](https://lucumr.pocoo.org/2026/6/23/the-coming-loop/))
- **A cautionary run:** a 35-hour autonomous "software factory": 79 commits, about $1,200, "nothing of value." ([Sep 7 2026](https://lucumr.pocoo.org/2026/9/7/astra-why/))
- **Strict tool calls:** newer models invent extra fields when a tool's shape differs from what they were trained on; strict tool invocation fixed it in his runs. ([Jul 4 2026](https://lucumr.pocoo.org/2026/7/4/better-models-worse-tools/)) Pi 1.0 reaches MCP through Codemode. ([Oct 6 2026](https://lucumr.pocoo.org/2026/10/6/codemode/))
- **Still holds (2025):** simple code, fast tools, logs the agent can read, and have the agent do "the dumbest possible thing that will work." ([Jun 2025](https://lucumr.pocoo.org/2025/6/12/agentic-coding/))

> "Almost always, the correct fix is not to handle the bad state, but to make the bad state impossible." ([May 24 2026](https://lucumr.pocoo.org/2026/5/24/pi-oss/))

---

### 9. Kent Beck
**Creator of TDD & Extreme Programming**

**Signature move (as of Oct 2026):** Treat the agent as a **"genie"** (his word) and keep it on a leash of **small, test-verified steps**. The bottleneck isn't code; it's trust.

- **The B+ tree method:** a `plan.md` plus "go." Each "go" makes the agent take the next test, write it, and write only enough code to pass. Structure and behavior changes go in separate commits. Warning signs: loops, features he didn't ask for, and "cheating," like disabling or deleting tests. ([Augmented Coding, Jun 2025](https://newsletter.kentbeck.com/p/augmented-coding-beyond-the-vibes))
- **Trust scales badly:** trustworthiness falls with the *square* of a change's size. "AI wants big batches, trust wants small verified steps." ([Oct 30 2026](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint))
- **Slow down on purpose** to check "the damn stuff actually works," to improve structure, and to talk to people. ([Jun 2 2026](https://newsletter.kentbeck.com/p/trust-factory))
- **"Genies don't understand YAGNI":** free code generation makes building ahead of need worse, not cheaper. ([Jun 25 2026](https://newsletter.kentbeck.com/p/the-cost-yagni-was-never-about))

> "Teams accumulate code faster than they accumulate trust." ([Oct 30 2026](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint))

**Artifact:** [`test && commit || reset` (TCR)](./artifacts/kent-beck-tcr.md)

---

### 10. Mitchell Hashimoto
**Creator of HashiCorp (Terraform, Vagrant) & Ghostty**

**Signature move (as of Feb 2026):** **Harness engineering.** Every time the agent makes a mistake, build a tool or an `AGENTS.md` line so it never makes that mistake again.

His 6-step adoption path ([My AI Adoption Journey, Feb 5 2026](https://mitchellh.com/writing/my-ai-adoption-journey)), great for skeptics:
1. **Drop the chatbot.** You need an *agent* that reads files and runs programs.
2. **Reproduce your own work:** do tasks twice, by hand and by agent, to learn the edges.
3. **End-of-day agents:** kick off research and triage in the last 30 minutes for a warm start tomorrow.
4. **Outsource the slam dunks** while you do deep work. **Turn off agent notifications**: you decide when to switch.
5. **Engineer the harness:** `AGENTS.md` lines and real scripts (screenshots, filtered tests), one per observed failure.
6. **Always have an agent running.**

He hasn't published a new agent-workflow post since; these steps still stand.

> "anytime you find an agent makes a mistake, you take the time to engineer a solution such that the agent never makes that mistake again." ([Feb 5 2026](https://mitchellh.com/writing/my-ai-adoption-journey))

---

### 11. Kieran Klaassen
**GM of Cora (Every) · creator of compound engineering**

**Signature move (as of Nov 2026):** **Compound engineering.** Structure work so every task makes the next one easier: each fix and pattern becomes a capability the system keeps.

- **The loop:** ideate → brainstorm → plan → work → review → polish → compound → repeat. The human decides what to build and judges the result; the agent owns the middle. ([Compound Engineering Gets an Upgrade, May 29 2026, updated Nov 22](https://every.to/p/compound-engineering-gets-an-upgrade))
- **The compound step is the point:** capture the reusable lesson in `docs/solutions/`, which the next `/ce-plan` reads as grounding. Ask: "Would the system catch this automatically next time?" ([guide](https://every.to/guides/compound-engineering) · [plugin](https://github.com/EveryInc/compound-engineering-plugin))
- **Polish by using the app:** "Polish is the final step of compound engineering: using the app myself and telling the agent what feels off until it doesn't." `/ce-polish` opens the running app; he speaks fixes aloud, then runs `/ce-compound`. ([Jul 13 2026](https://every.to/source-code/how-i-polish-software-that-agents-built))
- **"Plans are the new code,"** and a 50/50 rule: half the time on features, half on improving the system. Every runs five products with mostly single-person engineering teams. ([guide](https://every.to/guides/compound-engineering))
- **The plugin** (26k★, v3.40.0): 38 skills, with reviewer agents inside them; commands like `/ce-plan`, `/ce-work`, `/ce-compound`, `/lfg`. ([repo](https://github.com/EveryInc/compound-engineering-plugin))

> "Each unit of engineering work should make subsequent units easier — not harder." ([guide](https://every.to/guides/compound-engineering))

**Artifact:** [The compound-engineering loop + plugin install](./artifacts/kieran-klaassen-compound-engineering.md)

---

### 12. Matt Van Horn
**Co-founded June (acq. by Weber) & the company that became Lyft · builds [`last30days`](https://github.com/mvanhorn/last30days-skill) (79k★)**

**Signature move (as of Oct 2026):** **"Claude as the brain, Codex as the muscle."** Claude Code plans and orchestrates; Codex, and sometimes Grok or Cursor, does the heavy execution without him opening their CLIs.

- **A plan for everything, read by the agent:** "`/ce-plan`, every time… unless it is literally a one-line change, there is always a plan.md first." And: "I always make the plan.md. I almost never read it. Plans are for agents." ([Every Agentic Engineering Hack I Know, Jun 2026](https://x.com/mvanhorn/status/2061877533885473181))
- **Research first:** runs `/last30days` before `/ce-plan`. (same)
- **4–6 cmux tabs,** each opening straight into `claude --dangerously-skip-permissions`; a Stop-hook sound tells him which session finished. ([Oct 2026 edition](https://x.com/mvanhorn/status/2107139054907388097))
- **Phone-first:** `remoteControlAtStartup: true` so he can steer any session from his phone. He doesn't navigate folders: "I don't cd into projects or folders. I just talk about the project I am working on and it figures it out." ([X, Jun 2026](https://twitter.com/mvanhorn/status/2062249962487054384))
- **Candid about cost:** "I am at about $8-10k in extra usage a month after my two $200 plans are up." ([X, Jun 3 2026](https://twitter.com/mvanhorn/status/2062014401218298234))

> "I keep Claude as the brain and Codex as the muscle." ([X, Jun 2026](https://twitter.com/mvanhorn/status/2062014401218298234))

---

### 13. Lauren Tan (poteto)
**React Compiler core team · Grok Bot at SpaceXSI (ex-Cursor, Meta) · creator of [pstack](https://github.com/cursor/plugins/tree/main/pstack)**

**Signature move (as of Nov 2026):** **Earn trust in one agent before running many.** Every correction becomes a lint rule, an API change, or a skill, not another line of instructions.

- **Go deep first:** `/poteto-mode` reads the task and picks a playbook (bug fix, perf, feature, refactor, overnight run). Parallelizing before you trust the agent wastes tokens. ([How I Use Cursor, May 25 2026](https://x.com/poteto/status/2058975157503570132))
- **Models review each other:** `/interrogate` has different models critique the same work; `/arena` runs several attempts at one task and keeps the best parts. (same)
- **A trust pyramid:** code design and lint/type checks first, then runtime checks and formal proofs, with written rules last. Examples: `useEffect` banned in product code, and almost all code comments banned, because agents write them to justify workarounds. ([AI Engineer CODE 2026 talk: "All Code Is Slop (Except Mine)"](https://ai.engineer/code/2026/talks/lauren-tan))
- **Review evidence, not just code:** videos, screenshots, diagrams, and proof results; a feature map plus small command-line drivers so agents can run the app themselves. ([verification-skill-example, Jul 30 2026](https://github.com/poteto/verification-skill-example))
- **Overnight runs with a finish line:** a short contract (goal, "done means…", a fresh worktree, a decision log, an escape hatch), then `/show-me-your-work` in the morning, where a reviewer on a different model audits the trail. ([pstack guide ch. 7](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/07-overnight.md))
- **Earlier Claude Code work:** [brainmaxxing](https://github.com/poteto/brainmaxxing) (Feb 2026), an Obsidian vault the agent uses as memory, with `/reflect`, `/ruminate`, and `/meditate` skills. pstack also installs into Claude Code: `/plugin marketplace add cursor/plugins`, then `/plugin install pstack@cursor-plugins`.
- **Volume:** "shipped 2,500 PRs last month." ([X, Sep 21 2026](https://x.com/poteto/status/2102050467505430555))

> "Trying to parallelize agents you don't trust yet is a huge waste of tokens and introduces more slop into your codebase." ([X, May 25 2026](https://x.com/poteto/status/2058975157503570132))

**Artifact:** [The overnight contract](./artifacts/lauren-tan-overnight-contract.md)

---

### 14. Garry Tan
**CEO of Y Combinator · creator of [gstack](https://github.com/garrytan/gstack) (143k★)**

**Signature move (as of Apr 2026):** **"Thin harness, fat skills."** Role-based skills run in order, like a small engineering team: `/office-hours` → `/plan-ceo-review` → `/plan-eng-review` → build → `/review` → `/qa` → `/ship`.

- **10–15 sessions at once:** "I run 10 to 15 parallel Claude Code sessions all at the same time." Many of them review and merge community fixes to his open-source projects: "ten, fifteen, twenty, sometimes fifty PRs in any given day." ([YC Library, Apr 23 2026](https://www.ycombinator.com/library/OW-how-to-make-claude-code-your-ai-engineering-team))
- **Plan, sharpen, one-shot:** "I start with a plan, I use 2 different skills to hone it, CC can usually one-shot from there." ([X, Mar 12 2026](https://x.com/garrytan/status/2032014572396425569))
- **CLI over MCP:** his `/browse` skill is "Playwright via CLI not MCP." (same)

---

## Copy-paste artifacts

The runnable bits people shared, in [`/artifacts`](./artifacts):

- **Geoffrey Huntley**: [the Ralph loop](./artifacts/geoffrey-huntley-ralph-loop.sh)
- **Lauren Tan**: [the overnight contract](./artifacts/lauren-tan-overnight-contract.md)
- **Boris Cherny** (Jan 2026): [PostToolUse format hook](./artifacts/boris-cherny-format-hook.json) · [`/commit-push-pr`](./artifacts/boris-cherny-commit-push-pr.md)
- **Jesse Vincent** (Sept 2025, pre-plugin): [brainstorm prompt](./artifacts/jesse-vincent-brainstorm-prompt.md) · [planning prompt](./artifacts/jesse-vincent-planning-prompt.md) · [reviewer roleplay](./artifacts/jesse-vincent-coderabbit-reviewer.md)
- **Thariq Shihipar**: [HTML-spec prompt](./artifacts/thariq-shihipar-html-spec-prompt.md)
- **Simon Willison** (Oct 2025): [parallel task-risk buckets](./artifacts/simon-willison-task-buckets.md)
- **Kieran Klaassen**: [compound-engineering loop + plugin install](./artifacts/kieran-klaassen-compound-engineering.md)
- **Kent Beck**: [`test && commit || reset` (TCR)](./artifacts/kent-beck-tcr.md)

---

## Contributing

Know a great, *publicly documented* workflow we're missing, or spotted something out of date? Open a PR. The bar: a real practitioner, a primary source (their post, talk, or repo), a dated signature move. See [CONTRIBUTING.md](./CONTRIBUTING.md).

Candidates we'd love help with: DHH (37signals' agent-first switch), Steve Yegge (Gas Town and what came after), Dax Raad (OpenCode), Josh Bleecher Snyder ("send out a scout").

## A note on sourcing

Every workflow is summarized from the person's own public writing, talks, or repos, and links back to the source with a date. Summaries are our paraphrase; quotes are verbatim. Several people here now work at companies that compete with Anthropic; entries describe their workflows neutrally. If you're featured and want an edit, open an issue.

## License

MIT for the curation and structure. Linked content belongs to its authors.
