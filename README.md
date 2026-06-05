# Claude Code Workflows

> How the people who **build, ship, and push** Claude Code actually work — a curated, sourced collection of real agentic-coding workflows.

Most "Claude Code tips" posts are written by people who read the docs once. This is the opposite: the actual, documented workflows of the engineers who created Claude Code, ship the most code with it, or named the techniques everyone else copies. Every entry links to the primary source. Nothing here is invented.

If you want to go from "Claude wrote something, I guess I'll review it" to a real **agentic coding** practice, start with the patterns below, then steal whatever fits from the people who already figured it out.

---

## The patterns (almost) everyone converges on

Read 11 independent workflows and the same five ideas keep surfacing. If you do nothing else, do these:

1. **Plan before code.** Nearly everyone separates a *planning/spec* phase from an *execution* phase. Boris uses Plan mode until the plan is right; Jesse runs a whole brainstorm→plan→implement pipeline; Ralph writes specs to files first.
2. **Close the loop — the agent must verify its own work.** Tests, types, a browser, a log file, a `make` target. Boris says this alone improves quality "2–3×." Mitchell calls building these checks "harness engineering."
3. **Parallelism with isolation.** Multiple agents at once, each in its own `git checkout`/worktree or `/tmp` clone so they don't collide. Steipete runs 5–10; Boris 10+; Simon and Jesse 3–4.
4. **A living memory file.** `CLAUDE.md` / `AGENTS.md` / `fix_plan.md` that you (and the agent) update every time it makes a mistake. Knowledge compounds instead of resetting.
5. **Review shifts from code → architecture/prompts.** Steipete: "PRs are prompt requests." Boris: engineers review *steering*, not lines. Kieran: "compound engineering."

The rest is taste. Below is the taste.

---

## The practitioners

| # | Who | Known for | Signature move |
|---|-----|-----------|----------------|
| 1 | [Boris Cherny](#1-boris-cherny) | Creator of Claude Code (Anthropic) | Plan mode → auto-accept; verify everything |
| 2 | [Thariq Shihipar](#2-thariq-shihipar) | Claude Code team (Anthropic) | HTML files as specs, not Markdown |
| 3 | [Simon Willison](#3-simon-willison) | Co-creator of Django | Parallel agents by task-risk bucket |
| 4 | [Peter Steinberger](#4-peter-steinberger-steipete) | Creator of OpenClaw | 5–10 agents; "I ship code I don't read" |
| 5 | [Geoffrey Huntley](#5-geoffrey-huntley) | The "Ralph" technique | One bash loop, one task per iteration |
| 6 | [Matt Pocock](#6-matt-pocock) | TypeScript educator (118k★ skills) | Align first with a grilling session |
| 7 | [Jesse Vincent](#7-jesse-vincent) | Creator of "Superpowers" | Two sessions: architect + implementer |
| 8 | [Armin Ronacher](#8-armin-ronacher) | Creator of Flask | Simple code + fast tools the agent can run |
| 9 | [Kent Beck](#9-kent-beck) | Creator of TDD / XP | Tests as the leash on the "genie" |
| 10 | [Mitchell Hashimoto](#10-mitchell-hashimoto) | Creator of HashiCorp / Ghostty | 6-step adoption + harness engineering |
| 11 | [Kieran Klaassen](#11-kieran-klaassen) | GM of Cora (Every) | "Compound engineering" — every task an investment |

Copy-paste prompts, hooks, and scripts referenced below live in [`/artifacts`](./artifacts).

---

### 1. Boris Cherny
**Creator of Claude Code · Anthropic**

**Signature move:** Go back and forth in **Plan mode** until the plan is right, then switch to auto-accept and let Claude one-shot it.

- Runs many sessions **in parallel** — ~5 locally in the terminal, 5–10 on the web — each in its own `git checkout` (not branches/worktrees) to avoid conflicts; 10–20% get abandoned.
- **Doesn't customize Claude Code** — runs it stock. Opus with thinking for all coding.
- Each team keeps a `CLAUDE.md` in git (theirs is ~2.5k tokens) documenting mistakes + conventions; tags `@.claude` on PRs to fold learnings back in.
- Daily slash commands stored in `.claude/commands/` (e.g. a `/commit-push-pr` used dozens of times a day, with inline bash pre-computing git status).
- A `PostToolUse` hook auto-formats (`bun run format || true`) so CI doesn't break.
- Prefers a `/permissions` allowlist over `--dangerously-skip-permissions`.
- **The #1 tip:** give Claude a feedback loop to verify its work (test suite, browser via the Chrome extension) — "improves quality by 2–3×."

> "If my goal is to write a Pull Request, I will use Plan mode, and go back and forth with Claude until I like its plan. From there, I switch into auto-accept edits mode and Claude can usually 1-shot it. A good plan is really important!"

**Sources:** [Boris's X thread](https://x.com/bcherny/status/2007179832300581177) · [InfoQ: Inside the Workflow of Claude Code's Creator](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/) · [Anthropic: Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)

---

### 2. Thariq Shihipar
**Claude Code team · Anthropic**

**Signature move:** Ask Claude to write **plans and specs as HTML files, not Markdown.** HTML is portable, supports rich layout/mockups, Claude is good at ASCII diagrams inside it, and you can open it in a browser.

- The prompt is deliberately simple: *"Create an HTML file with a plan. Help me visualize. Include excerpts, mockups, code, whatever is needed."*
- Heavy on parallel agents and the Claude Agent SDK (he teaches the workshop).

> "HTML is the new Markdown." — on why Anthropic engineers reach for HTML output.

**Sources:** [The Unreasonable Effectiveness of HTML (X)](https://x.com/trq212/status/2052809885763747935) · [Lenny's Newsletter: HTML is the new Markdown](https://www.lennysnewsletter.com/p/how-i-ai-html-is-the-new-markdown) · [Claude Agent SDK workshop](https://www.youtube.com/watch?v=TqC1qOfiVcQ)

---

### 3. Simon Willison
**Co-creator of Django · the agentic-coding chronicler**

**Signature move:** Run parallel agents sorted by **task risk** — only the safe buckets go in parallel; the risky one you supervise.

- Four buckets: (1) **research / proof-of-concept**, (2) **"how does this work again?"** codebase spelunking, (3) **low-stakes maintenance** (kill that deprecation warning), (4) **carefully pre-specified work** (so review is cheap).
- Daily drivers: Claude Code + Codex CLI + Codex Cloud (async, launched from his phone). Multiple terminals, **YOLO mode** for low-risk tasks, fresh `/tmp` checkouts instead of worktrees.
- Coined **"vibe engineering"** — the disciplined counterpart to vibe coding.

> "I can only focus on reviewing and landing one significant change at a time, but I'm finding an increasing number of tasks that can still be fired off in parallel."

**Sources:** [Embracing the parallel coding agent lifestyle](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/) · [Designing agentic loops](https://simonwillison.net/2025/Sep/30/designing-agentic-loops/) · [coding-agents tag](https://simonwillison.net/tags/coding-agents/)

---

### 4. Peter Steinberger (steipete)
**Creator of OpenClaw · founder of PSPDFKit**

**Signature move:** Plan heavily, then **kick the agent off and walk away** — 5–10 agents running, staying in flow. "I ship code I don't read."

- ~6,600 commits in a single month, solo. "From the commits it might appear like it's a company. It's not."
- **"PRs are prompt requests"** — more interested in the prompt than the diff. Code review is replaced by architecture discussion.
- Prefers Codex for long-running tasks (Claude Code interrupts for clarification, which breaks flow). **Under-prompts on purpose** to discover unexpected solutions.
- **Local CI beats remote CI** — won't wait 10 minutes for a pipeline when agents can run tests locally. Close-the-loop (agents verify themselves) is the prerequisite.

> "Most code is boring data transformation. Focus your energy on system design instead."

**Sources:** [Pragmatic Engineer: "I ship code I don't read"](https://newsletter.pragmaticengineer.com/p/the-creator-of-clawd-i-ship-code) · [Just Talk To It](https://steipete.me/posts/just-talk-to-it) · [steipete.me](https://steipete.me/)

---

### 5. Geoffrey Huntley
**Inventor of the "Ralph" technique**

**Signature move:** Run the agent in a dead-simple bash loop, **one task per iteration**, and tune it with "signs" instead of blaming the tool.

```bash
while :; do cat PROMPT.md | claude-code ; done
```

- **One thing per loop.** Trust the model to pick the most important next thing. Relax later if it's going well; tighten when it drifts.
- **Specs live in files** (`specs/*`), generated by a long up-front conversation. A `fix_plan.md` TODO he watches like a hawk and deletes often.
- **Subagents as a scheduler** — keep the primary context window small; fan work out to subagents (search/writes parallel, build/test single to avoid backpressure).
- **Backpressure**: types + tests reject bad generations; "don't assume not implemented" (ripgrep is non-deterministic).
- `AGENT.md` self-improves: when Ralph learns the right command, it updates the file.

> "The technique is deterministically bad in an undeterministic world." Built an entire programming language (CURSED) this way.

**Sources:** [Ralph Wiggum as a "software engineer"](https://ghuntley.com/ralph/) · [Specs (ghuntley.com)](https://ghuntley.com/specs/)

---

### 6. Matt Pocock
**TypeScript educator · [`mattpocock/skills`](https://github.com/mattpocock/skills) (118k★)**

**Signature move:** Before any change, run a **grilling session** — make the agent interview *you* until you're both aligned.

Organizes his whole practice around four failure modes → fixes:
1. *Agent did the wrong thing* → **`/grill-me`** / **`/grill-with-docs`** (align before building).
2. *Agent too verbose* → a **`CONTEXT.md`** shared language ("materialization cascade" beats a paragraph).
3. *Code doesn't work* → feedback loops: **`/tdd`** (red-green-refactor) + **`/diagnose`**.
4. *Ball of mud* → **`/improve-codebase-architecture`**, run every few days.

> "Real engineering, not vibe coding." Small, composable, model-agnostic skills.

**Sources:** [`mattpocock/skills`](https://github.com/mattpocock/skills) · [aihero.dev](https://www.aihero.dev/)

---

### 7. Jesse Vincent
**Creator of "Superpowers" · obra/dotfiles**

**Signature move:** Two Claude sessions in the same worktree — an **"architect"** that plans and reviews, and an **"implementer"** that only executes — and you play PM between them.

- Always a fresh **git worktree** per task (often 3–4 parallel on one codebase).
- **Brainstorm prompt** → one question at a time, ~200–300 word chunks so you actually read it → design doc in `docs/plans/`.
- **Planning prompt** → "assume the engineer has zero context and questionable taste"; bite-sized tasks, DRY/YAGNI/TDD, frequent commits.
- Implementer executes 3–4 tasks at a time; architect reviews; **`/clear` (not `/compact`)** between chunks to keep context clean.
- For code review, a **roleplay** that lets the agent reject bad CodeRabbit suggestions: "should we hire this reviewer?"

> "Assume the engineer has zero context for our codebase and questionable taste. Document everything they need to know."

**Sources:** [How I'm using coding agents in September 2025](https://blog.fsck.com/2025/10/05/how-im-using-coding-agents-in-september-2025/) · [Superpowers (October 2025)](https://blog.fsck.com/2025/10/09/superpowers/) · [his CLAUDE.md](https://github.com/obra/dotfiles/blob/main/.claude/CLAUDE.md)

---

### 8. Armin Ronacher
**Creator of Flask / Jinja · Sentry**

**Signature move:** Optimize the whole codebase so the **agent's tools are fast and its code is simple** — the loop speed is the real bottleneck.

- Runs `claude --dangerously-skip-permissions` (aliased `claude-yolo`), risk managed via Docker. Sonnet, token-efficient (avoids screenshots/browser when possible).
- **Recommends Go** for new agent-built backends: test caching, structural interfaces, low ecosystem churn, explicit context — all easy for agents. Python's slow process startup hurts the loop.
- **Anything can be a tool** — shell scripts, a `Makefile`, a log file. Tools must be fast, friendly, and protected against an "LLM chaos monkey." Logs to a file so the agent can `cat` them to debug.
- **Write simple code**: prefer functions over classes, plain SQL over ORM cleverness, keep permission checks local and visible. Prefer code generation over new dependencies; be conservative about upgrades.

> "Have the agent do the dumbest possible thing that will work."

**Sources:** [Agentic Coding Recommendations](https://lucumr.pocoo.org/2025/6/12/agentic-coding/) · [Things That Didn't Work](https://lucumr.pocoo.org/2025/7/30/things-that-didnt-work/)

---

### 9. Kent Beck
**Creator of TDD & Extreme Programming · "Tidy First?"**

**Signature move:** Treat the agent as an **"unpredictable genie"** and use **tests as the leash** — TDD becomes the control system for non-deterministic generation.

- Built a production-competitive B+ tree library via "augmented coding" — guiding, not typing.
- The genie's *timing* is the problem: it makes design decisions (package boundaries) far too early. Your job is to slow those down.
- Tests give you a fast, objective signal to keep the genie honest — the discipline matters *more* with agents, not less.
- His minimalist feedback loop, **`test && commit || reset` (TCR)**: run tests, commit if green, hard-reset if red — a brutal way to keep changes tiny and the agent honest.

> "I've spent the last year deep in augmented coding — how genies change what programmers do & don't do." ([@KentBeck, Feb 2026](https://twitter.com/KentBeck/status/2023517997139472812))

**Sources:** [Augmented Coding: Beyond the Vibes](https://tidyfirst.substack.com/p/augmented-coding-beyond-the-vibes) · [Pragmatic Engineer: TDD, AI agents and coding with Kent Beck](https://newsletter.pragmaticengineer.com/p/tdd-ai-agents-and-coding-with-kent)

---

### 10. Mitchell Hashimoto
**Creator of HashiCorp (Terraform, Vagrant) & Ghostty**

**Signature move:** **"Harness engineering"** — every time the agent makes a mistake, build a tool or an `AGENTS.md` line so it can never make that mistake again.

His 6-step adoption path (great for skeptics):
1. **Drop the chatbot** — you need an *agent* (reads files, runs programs).
2. **Reproduce your own work** — do tasks twice (by hand, then by agent) to learn the edges.
3. **End-of-day agents** — kick off research/triage in the last 30 min for a "warm start" tomorrow.
4. **Outsource the slam dunks** — let agents do high-confidence work while you do deep work. **Turn OFF agent notifications** — *you* decide when to context-switch.
5. **Engineer the harness** — `AGENTS.md` lines + real scripts (screenshots, filtered tests), one per observed failure.
6. **Always have an agent running** — "is there something an agent could be doing right now?"

> "Anytime you find an agent makes a mistake, engineer a solution such that the agent never makes that mistake again."

**Sources:** [My AI Adoption Journey](https://mitchellh.com/writing/my-ai-adoption-journey) · [Vibing a Non-Trivial Ghostty Feature](https://mitchellh.com/writing/non-trivial-vibing)

---

### 11. Kieran Klaassen
**GM of Cora (Every) · creator of "compound engineering"**

**Signature move:** **Compound engineering** — structure work so every task makes the *next* one easier. Each bug fix, pattern, and review becomes a permanent capability the system keeps, instead of complexity it accumulates.

- A **7-step loop**: *ideate → brainstorm → plan → work → review → polish → compound*. The human decides what to build and judges the result; the agent owns the middle.
- **The compound step is the whole point** (and the one most people skip): after shipping, capture the reusable insight and write it into `CLAUDE.md`/`AGENTS.md` so the system catches it automatically next time. "Would the system catch this next time?"
- **"Plans are the new code"** — the plan doc is the most important artifact. **50/50 rule:** half your time on features, half on improving the system (review agents, test generators, docs).
- Runs **parallel agents** across Every's six products with ~single-person teams; ships the whole workflow as a real plugin (`EveryInc/compound-engineering-plugin` — 40+ agents, 30+ slash commands, 35+ skills).

> "Each unit of engineering work should make subsequent units easier — not harder."

**Sources:** [Every: Compound Engineering (guide)](https://every.to/guides/compound-engineering) · [My AI Had Already Fixed the Code Before I Saw It](https://every.to/source-code/my-ai-had-already-fixed-the-code-before-i-saw-it) · [compound-engineering-plugin](https://github.com/EveryInc/compound-engineering-plugin)

---

## Copy-paste artifacts

The real, runnable bits people shared — see [`/artifacts`](./artifacts):

- **Geoffrey Huntley** — [the Ralph loop](./artifacts/geoffrey-huntley-ralph-loop.sh)
- **Boris Cherny** — [PostToolUse auto-format hook](./artifacts/boris-cherny-format-hook.json) · [the `/commit-push-pr` pattern](./artifacts/boris-cherny-commit-push-pr.md)
- **Jesse Vincent** — [brainstorm prompt](./artifacts/jesse-vincent-brainstorm-prompt.md) · [planning prompt](./artifacts/jesse-vincent-planning-prompt.md) · [CodeRabbit reviewer roleplay](./artifacts/jesse-vincent-coderabbit-reviewer.md)
- **Thariq Shihipar** — [HTML-spec prompt](./artifacts/thariq-shihipar-html-spec-prompt.md)
- **Simon Willison** — [the parallel task-risk buckets](./artifacts/simon-willison-task-buckets.md)
- **Kieran Klaassen** — [the compound-engineering loop + plugin install](./artifacts/kieran-klaassen-compound-engineering.md)
- **Kent Beck** — [`test && commit || reset` (TCR)](./artifacts/kent-beck-tcr.md)

---

## Contributing

Know a great, *publicly documented* workflow we're missing? Open a PR. The bar: a real practitioner, a primary source (their post / talk / repo), and a distilled signature move. See [CONTRIBUTING.md](./CONTRIBUTING.md).

Roster candidates we'd love help adding: Josh Bleecher Snyder ("send out a scout"), Steve Yegge, Dax Raad (OpenCode), DHH, Indragie Karunaratne.

## A note on sourcing

Every workflow here is summarized from the person's own public writing, talks, or repos and links back to the source. Summaries are our paraphrase; quotes are verbatim. If you're one of the people featured and want an edit, open an issue.

## License

MIT for the curation/structure. Linked content belongs to its authors.
