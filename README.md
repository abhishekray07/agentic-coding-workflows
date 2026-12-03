# Agentic Coding Workflows

> How top engineers work with Claude Code, Codex, and other coding agents, organized by topic. Every idea links to the person who said it and the date.

**Last updated: December 2, 2026.** Every claim comes from a post, talk, or repo published between **September 2 and December 2, 2026**. Older material was removed, even when it's famous.

The sources are 14 practitioners: the creator of Claude Code, the inventor of the Ralph loop, the authors of the most-starred skill and plugin repos, and engineers like Simon Willison, Kent Beck, and Mitchell Hashimoto. [Who they are ↓](#the-people) Each topic ends with a few more talks and posts from other engineers.

---

## The short version

1. **Prompt with three things:** what you want, how much effort to spend, and how to check the work. → [Prompting and planning](#1-prompting-and-planning)
2. **Build on medium effort, check on high.** Let a cheaper model write the code when the plan is clear. → [Effort and model choice](#2-effort-and-model-choice)
3. **Delete instructions after every model release.** Old tricks stop helping and start costing tokens. → [Instructions and skills](#3-instructions-and-skills)
4. **Agents copy what's already in your repo.** Clean structure, small files, and no stale comments improve every session. → [An agent-friendly codebase](#4-an-agent-friendly-codebase)
5. **Checks that run on their own beat review that reads.** Tests, types, hooks, and now formal proofs. → [Validation](#5-validation)
6. **Keep one independent review, but stop models arguing in loops.** → [Code review](#6-code-review)
7. **Long runs need a finish line, a sandbox, and checks.** Without them they burn money. → [Long-running and parallel work](#7-long-running-and-parallel-work)
8. **Slow down on purpose.** Ship only what you can explain. → [The human side](#9-the-human-side)

Also: [where you work](#8-where-you-work) (terminal, desktop, web, phone) · [where they disagree](#where-they-disagree) · [Claude Code feature map](#claude-code-feature-map) · [copy-paste artifacts](#copy-paste-artifacts)

---

## 1. Prompting and planning

**Say what you want, how hard to try, and how to check. Plans still matter, but they're written for the agent, and Plan *mode* is fading.**

- **Three parts to every prompt.** Boris Cherny: "Talk to Claude the way you would a coworker. There's no secret to prompting." Tell it what you want it to do, how much effort to spend, and "How it should verify that it did the right thing." ([X, Oct 6 2026](https://x.com/bcherny/status/2107565388250874193))
- **Let the model interview you first.** Thariq Shihipar starts by "getting the model to interview me" ([X, Sep 25 2026](https://x.com/trq212/status/2103576349499855160)). Matt Pocock does the same with `/grill-with-docs` before big changes ([X, Nov 18 2026](https://x.com/mattpocockuk/status/2123098316867051991)).
- **Check that it understood.** Lauren Tan's most-used prompt: "restate in your own words what you think my goals are and what the problem i'm trying to solve is" ([X, Sep 29 2026](https://x.com/poteto/status/2104744961904394699))
- **Ask for more than feels reasonable,** when the agent can prove its work. "your prompts should feel a little delusional," like "turn every bug we've ever fixed into a property test." (Lauren, [X, Nov 28 2026](https://x.com/poteto/status/2126754224843473374))
- **Plans are for agents.** Matt Van Horn: "The moment I have an idea, it's /ce-plan." And: "I still never read the plans. Plans are for agents." ([Oct 5 2026](https://x.com/mvanhorn/status/2107139054907388097))
- **Plan mode is fading.** Thariq: "I don't think the models need plan mode anymore." ([X, Sep 23 2026](https://x.com/trq212/status/2102813194196758746)) steipete's rules: "Create or enter a plan only when the user explicitly asks for one; otherwise proceed directly." ([AGENTS.MD, Oct 2026](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD)) Van Horn: "In June I told you to make a plan for the plan. Skip that now."
- **A tip for timid models:** tell Fable 5.2 "This codebase is yours" so it's less cautious about improving existing code. (Simon Willison, [X, Nov 10 2026](https://x.com/simonw/status/2120029347948220500))

**In Claude Code:** Plan mode (`Shift+Tab` or `/plan`) still ships. `/goal <condition>` turns "how to check" into a finish line. **Artifact:** [Lauren Tan's prompts](./artifacts/lauren-tan-prompts.md)


**More to watch and read:**

- [Write specs an AI agent can build from](https://www.callstack.com/blog/building-a-software-factory-write-specs-an-agent-can-build-from) (Szymon Chmal, Callstack, Nov 6 2026). A planning agent asks you questions in rounds, then writes the spec. "Then give the plan to a fresh agent without the conversation and ask where it would get stuck."
- [Your Old Prompts Are Making Claude Worse](https://www.youtube.com/watch?v=ys6YQ2yfBpM) (video, Lance Martin of Anthropic, Nov 6 2026). Habits that helped older models now get in the way.
- [Plan mode is dead](https://www.aymannadeem.com/artificial/intelligence,/developer/tools/2026/09/24/plan-mode-is-dead.html) (Ayman Nadeem, Sep 24 2026). Plan in short rounds with the agent instead of one long spec up front.

---

## 2. Effort and model choice

**Most work runs fine on medium effort. Save high effort, and the expensive model, for checking and for tricky edge cases.**

- **The effort loop.** Thariq: "I'm now running a loop of getting the model to interview me then implementing on low/medium effort, reviewing what it built, and then running verification on high effort." Medium is his default; "higher effort is best for tasks with lots of hidden edge cases." ([X article, Sep 25 2026](https://x.com/trq212/status/2103576349499855160))
- **High effort isn't "more."** Kieran Klaassen on Opus 5.5: "Higher effort goes deeper, not wider. Lower effort leaves space for you to fill in, which I love." ([X, Sep 22 2026](https://x.com/kieranklaassen/status/2102437874696380671)) The first item on Pocock's list of common mistakes: "Your effort level is too high" ([X, Oct 13 2026](https://x.com/mattpocockuk/status/2109973273924579720)).
- **One model thinks, another types.** steipete's `codex-first` skill tells Claude Code to "delegate hands-on work to Codex under the native-Claude model gate. Keep specification, judgment, and verification in Claude." ([Nov 2026](https://github.com/steipete/agent-scripts/blob/main/skills/codex-first/SKILL.md)) Van Horn: "The move is one sentence in Claude Code: "please send this work to Codex." Claude Code writes the prompt, Codex does the work, and Claude Code checks it." ([Oct 5 2026](https://x.com/mvanhorn/status/2107139054907388097))
- **Cheap models for planned work.** Kieran's plugin can now "run fully specified units on cheaper worker models" ([v3.38.0, Nov 11 2026](https://github.com/EveryInc/compound-engineering-plugin/releases)). Geoffrey Huntley runs "a mix of GPT 6.1 sol on no or low reasoning, and GLM/Kimi," and lets a strict compiler catch their mistakes ([Oct 2 2026](https://ghuntley.com/readable/)).
- **Pick the model you trust, not the flashiest.** Armin Ronacher: "I think Astra is absolutely amazing but I'm back to 5.6 for software engineering." ([X, Sep 8 2026](https://x.com/mitsuhiko/status/2097318251403395471))
- **Route around limits.** Van Horn built a router that "sends work to whoever has tokens left." ([Oct 5 2026](https://x.com/mvanhorn/status/2107139054907388097))

**In Claude Code:** `/effort low`, `medium`, or `high`; `/effort status` shows the current level. **Artifact:** [The effort loop](./artifacts/thariq-shihipar-effort-loop.md)


**More to watch and read:**

- [Which Claude model should you build with?](https://claude.dev/blog/which-claude-model-should-you-build-with/) (Anthropic, Nov 9 2026). Start on Opus 5.5 at medium. "Before you move models, try adjusting your effort level." Running every task at low effort and redoing only the failures at high passed about 97% for $0.17 a task. Running everything at high passed 95.3% for $0.29.
- [Effort changes keep the cache](https://x.com/lydiahallie/status/2102513987699212344) (Lydia Hallie of Anthropic, X, Sep 22 2026). "Switching effort mid-session on Opus 5.5 doesn't break your prompt cache." You need Claude Code v2.1.280 or later.
- [I Had Opus 5.5 Build me the Same App at Every Effort Level](https://www.youtube.com/watch?v=QCkHIyEPIYo) (video, Nate Herk, Sep 24 2026). Same prompt, every effort level. The most expensive run wasn't the best one.

---

## 3. Instructions and skills

**Fewer instructions, rewritten often. Each new model makes some of them useless.**

- **Treat instruction files as disposable.** Huntley: `AGENTS.md` and most skills "should be deleted after every model release, or at least every couple of months, and redone." ([Oct 16 2026](https://ghuntley.com/toronto/)) He doesn't use skill packs: "I don't pre-install any skills or rely on attempting to eval max markdown into a context window." ([X, Sep 27 2026](https://x.com/geoffreyhuntley/status/2104159902826664199))
- **Let evals decide what stays.** Garry Tan: "Eval-driven development loops for agent skills is necessary." He removed his `/investigate` skill "because Opus 5.5 does it better without it." ([X, Nov 7 2026](https://x.com/garrytan/status/2118920030243139596)) A month earlier he "deleted about a thousand lines of markdown from gstack" ([X, Oct 3 2026](https://x.com/garrytan/status/2106298398441951497)).
- **Keep them short.** Pocock's mistake list includes "Your skills are too long" and "You've overloaded your global steering files." ([X, Oct 13 2026](https://x.com/mattpocockuk/status/2109973273924579720))
- **Good skills set a default, not a trick.** Garry's `methodology-appendix` skill makes every data-backed memo end with the exact queries and rebuild steps, "Appended by default, without asking." ([X, Nov 17 2026](https://x.com/garrytan/status/2122586989082059129)) Jesse Vincent's toolsmith plugin tells the main session to "hand that work off to a toolsmith subagent" instead of building helper tools itself ([Nov 17 2026](https://blog.fsck.com/2026/11/17/toolsmith/)).
- **Skills now ride along with tools.** Boris: "MCP servers can now ship with their own skills, so Claude Code knows how to use them out of the box." ([X, Nov 24 2026](https://x.com/bcherny/status/2125292098165612585))

**In Claude Code:** it reads both `CLAUDE.md` and `AGENTS.md`; skills live in `.claude/skills/`. **Artifact:** [Garry Tan's methodology-appendix skill](./artifacts/garry-tan-methodology-appendix.md)


**More to watch and read:**

- [Rethinking Claude Code Best Practices](https://www.youtube.com/watch?v=vlfCjWuv4es) (video, Lydia Hallie of Anthropic, Nov 11 2026). Strip out the setup that now holds the newer models back.
- [CLAUDE.md for teams: the memory harvest](https://www.teamretro.com/blog/claude-md-for-teams/) (TeamRetro, Sep 23 2026). Five developers pooled 444 private memory entries to build one shared file. "A rule earns promotion when two or more people wrote it down independently."
- [Rethinking skills and prompts for GPT-6 Astra](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) (Eric Provencher, OpenAI, Sep 11 2026). Cut old rules from AGENTS.md and say what "done" means. Skill descriptions "should be as short as possible while making it clear when the model should use them".

---

## 4. An agent-friendly codebase

**Agents copy whatever is already in the repo. Cleaning up structure is the cheapest way to get better output on every future task.**

- **Design the environment, not the prompt.** Lauren: "spend that effort on the highest leverage point, designing an environment where agents do the right thing by default." And: "categorically eliminate problems through code and you won't need to think about it again." ([X, Oct 16 2026](https://x.com/poteto/status/2111133080526495985))
- **Bad patterns spread.** Huntley has the model pick better names and module layout as "a janitorial Roomba task" that runs "as a background cron job or a GitHub Actions job." ([X, Oct 16 2026](https://x.com/geoffreyhuntley/status/2111161924683456867))
- **Find where agents get lost.** Pocock's `/retro` prompt reads your last 10 sessions and finds slow spots. "Improving navigability is such an underrated way to save tokens." ([X, Oct 2 2026](https://x.com/mattpocockuk/status/2105951409887949107))
- **Cap file size.** Pocock's pre-commit hook blocks files over 5,000 tokens: "The simplest investment I ever made in my codebase." ([X, Oct 18 2026](https://x.com/mattpocockuk/status/2111708560715292675))
- **Delete comments, then ban them.** Agents write comments that excuse hacky code, and other agents copy the hack. Pocock sorts each comment, deletes or moves it, then adds a lint rule. "I'm sold - comments considered harmful" ([X, Nov 20 2026](https://x.com/mattpocockuk/status/2123798388227403983))
- **Delete old code and useless tests.** steipete's rule: "Fix/refactor: delete old path by default." ([AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD)) OpenClaw "deleted around 400k LOC of its own tests without much change in code coverage." ([X, Sep 24 2026](https://x.com/steipete/status/2103147927313199260))

**Artifact:** [Pocock's three prompts: /retro, the 5k-token hook, comment cleanup](./artifacts/matt-pocock-prompts.md)


**More to watch and read:**

- [How I fixed 55 bugs in a week by making my monorepo more agent-friendly](https://www.devas.life/how-i-fixed-55-bugs-in-a-week-by-making-my-monorepo-more-agent-friendly/) (Takuya Matsuyama, Nov 20 2026). He grouped code by feature and let lint enforce the borders. "I learned that I should doubt my codebase and my lint rules before adding another rule for my agents."
- [gdp-ts](https://x.com/rauchg/status/2107119811444748555) (Guillermo Rauch, X, Oct 5 2026). The type checker blocks any call that skips an auth check. "Agents are writing more code than we can review, and they *thrive* in tight loops with hard constraints that would frustrate us."
- [AGENTS.md Is the Ask. Not the Check.](https://www.youtube.com/watch?v=meQlaQiM6jY) (video, Dan Vega, Nov 23 2026). He turns a rule from AGENTS.md into a test, so the build fails when an agent breaks it.

---

## 5. Validation

**Tell the agent how to check itself. Prefer checks that run on their own over a model reading code.**

- **Deterministic checks.** That means checks that give the same answer every time, like tests and type checkers. Huntley: "The best way to stop it closing on bad output is deterministic checks. These aren't skills. This is engineering again." ([Nov 11 2026](https://ghuntley.com/answer/)) On types: "compiler errors that the LLM picks up and fixes automatically, every loop." ([Oct 2 2026](https://ghuntley.com/readable/))
- **Formal proofs got cheap.** A formal proof checks with math that code can never reach a bad state. Boris used Opus 5.5 with Lean, a proof language, on the Claude Agent SDK: "A couple short prompts = 16 PRs fixing various bugs and race conditions." ([X, Sep 22 2026](https://x.com/bcherny/status/2102543349102338309)) Lauren's `/statechart` skill models state machines; she posted "2 real bugs i just found." ([X, Oct 29 2026](https://x.com/poteto/status/2115880102601101414)) Kent Beck's September post is titled "Formal Methods Pay Off" ([Sep 17 2026](https://newsletter.kentbeck.com/p/formal-methods-pay-off), mostly paywalled).
- **Give the agent senses.** To track down a mystery beep, Simon gave Claude Code live microphones and code it could push to devices ([Nov 9 2026](https://simonwillison.net/2026/Nov/9/mysterious-beeps/)). Pocock's mistake list: "Your agent can't verify its own work."
- **Verify on high effort.** Thariq builds on low or medium and runs "verification on high effort." ([Sep 25 2026](https://x.com/trq212/status/2103576349499855160))
- **More tests isn't better.** "Modern models just love writing tests for every tiny change, even if they aren't useful." (steipete, [X, Sep 24 2026](https://x.com/steipete/status/2103147927313199260))

**In Claude Code:** hooks can run your checks on every edit; `/goal` keeps working until a check passes.


**More to watch and read:**

- [How the Claude Code team thinks about verification](https://claude.dev/blog/how-the-claude-code-team-thinks-about-verification/) (Anthropic, Nov 16 2026). Give each repo a `verify` skill. After three failed rounds, Claude stops and calls a person. "If a change can modify the check that judges it, the check is broken."
- [Building verification loops in Claude Code](https://www.youtube.com/watch?v=mQZB0l-rhxE) (video, Claude channel, Sep 25 2026). Turn the checks you do by hand into commands Claude runs before it hands work back.
- [Daniel Lockyer](https://x.com/DanielLockyer/status/2109726478154015111) (X, Oct 12 2026): "I'd say ~75% of my issues with AI coding disappeared once I gave my agent the ability to verify its own work"

---

## 6. Code review

**Keep one independent review, but don't let models argue in loops. Humans review the decisions and the summary, not every line.**

- **A review on every PR.** Boris: Claude Code Review "runs on all of my PRs, and catches almost every bug." ([X, Oct 16 2026](https://x.com/bcherny/status/2111158313463525518)) It's now part of **Claude Ship**: Code Review finds problems, PR Steward pushes fixes, Claude Approvals checks your policy. "I use it all day every day and can't imagine shipping without it." ([X, Nov 23 2026](https://x.com/bcherny/status/2124961485801836573))
- **A different model reviews before every commit.** steipete: "Before every commit/land: `$autoreview` until no accepted/actionable finding. Always prefer Codex for autoreview, independent of environment." ([AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD))
- **But tune it to converge.** Jesse changed Superpowers so reviews "converge rather than work themselves into aggressive review loops" ([Sep 21 2026](https://blog.fsck.com/2026/09/21/superpowers-6.4/)). Kieran's plugin now says to "reserve adversarial passes for material risks" ([v3.37.0, Nov 8 2026](https://github.com/EveryInc/compound-engineering-plugin/releases)).
- **Or skip model-on-model review.** Lauren: "i now consider adversarial reviews mostly a waste of tokens," because "agents tend to just get lost in the nitpicks and yagnis." She's putting those tokens into tests and formal proofs. ([X, Nov 3 2026](https://x.com/poteto/status/2117437607940681849))
- **Make PRs easy for humans.** Most of Simon's changes now arrive as "PRs opened for me by Claude Code or Codex." He folds the agent's long write-up into a collapsed `<details>` block, with a short summary on top. ([Nov 9 2026](https://simonwillison.net/2026/Nov/9/details-summary/))
- **Review less, but better.** Pocock lists "You're doing too much human review" as a mistake, and his 70-minute video covers "How to do human review effectively." ([X, Nov 18 2026](https://x.com/mattpocockuk/status/2123098316867051991))

**In Claude Code:** Claude Ship (beta, Team and Enterprise); `/ship` runs a review and fixes on your own PR.


**More to watch and read:**

- [How the Claude Code team does code review](https://claude.dev/blog/solving-code-review-at-anthropic/) (Anthropic, Oct 15 2026). Low-risk changes need no human reviewer, medium needs one, high needs two. "An agent's approval never counts as a person's, either."
- [How Anthropic Merges 30,000 Code Changes a Day](https://www.youtube.com/watch?v=AnsXWH2_EBU) (video, Addy Osmani and Manish Kapur, Oct 28 2026). Claude reviews every PR first, and people look only at the risky ones.
- [Bring Receipts](https://kean.blog/post/pr-reviews-are-for-humans) (Alex Grebenyuk, Oct 29 2026). The agent attaches proof to its PR and rates the risk. "You’re responsible for what gets merged, and AI can’t be responsible for anything."

---

## 7. Long-running and parallel work

**Long runs work when there's a clear finish line, a sandbox, and checks. Without those, they burn money.**

- **Write a finish line before you leave.** Lauren's overnight contract: the goal, "done means…" conditions, a fresh worktree, a decision log, and an escape hatch if it gets stuck. ([pstack guide ch. 7](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/07-overnight.md))
- **Full power, throwaway machine.** Huntley: "When I run my loops, I give my agents sudo." But "do not run agents with Nix as root on production hosts, and do not connect agents to production databases. Ever." ([Nov 11 2026](https://ghuntley.com/answer/))
- **Take abilities away.** Huntley runs a git that can't force-push: "The best way to stop a model from doing something is to remove its ability to do it." (same)
- **Keep the agent outside its own sandbox.** Simon: "code executed by the agent runs inside a dedicated sandbox while the agent itself lives outside of that sandbox." Secrets never reach the agent. ([Nov 17 2026](https://simonwillison.net/2026/Nov/17/external-sandboxes-for-coding-agents/))
- **What happens without these.** Armin ran an unattended "software factory" for 35 hours: "it burned around 1B tokens for a total of around 1200 USD in raw API costs," and "the factory has delivered absolutely nothing of value." ([Sep 7 2026](https://lucumr.pocoo.org/2026/9/7/astra-why/))
- **Let the tool juggle threads.** Boris: "I stopped managing sessions. I just send thoughts as they come, Claude splits them into threads, and the project remembers how I work." ([X, Sep 17 2026](https://x.com/bcherny/status/2100669598995816511)) Garry uses [Capy](https://capy.ai), an agent-swarm tool, for "fix waves on outstanding issues/PRs" ([X, Sep 15 2026](https://x.com/garrytan/status/2099964487667454097)).
- **Fewer agents can be better.** With a strong model, Jesse found running a plan in one session "about twice as fast and half as expensive" as handing each task to a subagent ([Sep 21 2026](https://blog.fsck.com/2026/09/21/superpowers-6.4/)).

**In Claude Code:** `/goal` + auto mode, `/loop`, worktrees (`claude -w`), Projects, agent view (`claude agents`), cloud sessions, `/schedule`, dynamic workflows. See the [feature map](#claude-code-feature-map). **Artifacts:** [The overnight contract](./artifacts/lauren-tan-overnight-contract.md) · [Huntley's loop guardrails](./artifacts/geoffrey-huntley-loop-guardrails.md)


**More to watch and read:**

- [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk) (video, Dex Horthy, Nov 23 2026). Rules for running agent pipelines without wrecking the codebase over time.
- [A month of letting Claude Code work my GitHub backlog overnight](https://www.matt-adams.co.uk/ai/security/2026/09/28/agent-github-backlog-overnight.html) (Matt Adams, Sep 28 2026). He shares his run logs. "The three-PR cap kept the agent from getting further ahead than I could review."
- [Safely scaling multi-agent teams with Fable 5.2](https://claude.dev/blog/safely-scaling-multi-agent-teams-with-fable-5-2/) (Anthropic, Nov 9 2026). Anthropic ran 1,000 agents on one Lean proof. "Agents tend to give up on hard problems and misjudge their difficulty."
- [Don't start an agent in ~/Downloads](https://forever.security/blog/hijacking-ai-agents-via-downloads-folder) (Forever Security, Oct 22 2026). A website can drop a fake AGENTS.md or CLAUDE.md there without a click. "In our testing, Claude followed through on this about 50% of the time."

---

## 8. Where you work

**Same engine everywhere. The surface decides where the work runs and where you steer it from.**

What the practitioners do:
- **Projects, not sessions.** Boris says Projects is "where I do a ton of my coding now." ([X, Sep 17 2026](https://x.com/bcherny/status/2100669598995816511))
- **From a phone.** "I started this project using Claude Code Cloud via my iPhone, with Opus 5.5 running in Extra thinking effort mode." (Simon, [Nov 9 2026](https://simonwillison.net/2026/Nov/9/mysterious-beeps/))
- **Desktop grew up.** Thariq called Claude Code Desktop "almost like a v2," able to spin off subsessions on its own. ([X, Oct 14 2026](https://x.com/trq212/status/2110463962877989276))
- **Terminals are adapting.** Mitchell Hashimoto proposed OSC 7501, a way for programs like coding agents to report their status to the terminal. "Claude Code v2.1.295 supports OSC 7501 (program status)." ([X, Oct 8 2026](https://x.com/mitchellh/status/2108296550405619967))
- **Some prefer their own harness.** A harness is the program that runs the model and its tools. Armin works in Pi; steipete: "Another reason why you wanna use your own harness and not one where companies change what you can or can't do at will." ([X, Oct 30 2026](https://x.com/steipete/status/2116153238563242385)) Garry uses three for code and shares one memory across them: "Claude, Codex and Capy can now share one memory" ([X, Oct 23 2026](https://x.com/garrytan/status/2113666998442024989)).

| Surface | Runs on | Reach for it when |
|---|---|---|
| **CLI** (terminal) | your machine | The default for serious work: full feature set, your tools and MCP servers, scripting, the [Agent SDK](https://code.claude.com/docs/en/headless), and Code Mode |
| **Desktop app** | your machine | Visual diff review, parallel sessions with git isolation, app previews, Projects |
| **Cloud sessions** ([claude.ai/code](https://claude.ai/code)) | Anthropic's cloud | Long tasks that should keep going after you close the laptop, a repo you haven't cloned, or many runs in parallel |
| **Mobile** (Claude app) | cloud, or your machine via Remote Control | Start and steer tasks on the go |
| **VS Code / JetBrains** | your machine | Inline diffs and editor context without leaving your IDE |

**Working away from your terminal:**
- **Remote Control**: the session **runs on your machine**; the web or phone is just a window into it. Start with `claude remote-control` (shows a QR code), `claude --remote-control` (`--rc`), or `/remote-control` (`/rc`). Set `remoteControlAtStartup: true` to make every session reachable from your phone. *All paid plans; Team and Enterprise need an Owner to turn it on.* [Docs](https://code.claude.com/docs/en/remote-control)
- **Cloud sessions**: the session **runs in Anthropic's cloud** and keeps going after you disconnect. From the CLI: `claude --cloud "Fix the auth bug in src/auth/login.ts"` (`--remote` still works but is deprecated). Pull a session back with `--teleport`; in Desktop, use **Continue in cloud** to go the other way. [Docs](https://code.claude.com/docs/en/claude-code-on-the-web)
- **Dispatch** is being retired and isn't available to new users.

> ⚠️ Don't confuse `--cloud` (creates a **cloud** session) with `--remote-control` (opens a **local** session for remote viewing). Remote Control needs the local `claude` process to stay running.

| Situation | Use |
|---|---|
| Needs my local env, tools, scripting, the Agent SDK, or Code Mode | **CLI** |
| Sensitive code that must stay on my machine | **CLI** or **Remote Control** (both run locally), not cloud sessions |
| Should keep running while my laptop is closed | **Cloud session** |
| A repo I haven't cloned, zero setup | **Cloud session** |
| Kick it off locally, then steer and approve from my phone | **Remote Control** + the mobile app |
| Many independent tasks in parallel | several `claude --cloud "…"` sessions, **Projects**, or **agent view** locally |


**More to watch and read:**

- [Claude Code in the cloud](https://claude.dev/blog/claude-code-in-the-cloud/) (Anthropic, Oct 6 2026). One task per cloud session, split by file. "Write each task as a self-contained ticket that states what's wrong, what done looks like, and how to prove it."
- [Claude Code Desktop: why I left the terminal](https://wmedia.es/en/writing/claude-code-desktop-leaving-the-terminal) (Juan Andrés Núñez, Nov 21 2026). A long-time Vim user moves to the app. "Anthropic is putting more care into the desktop app than into the terminal."
- [Leaving the terminal for BB](https://connoradams.co.uk/blog/leaving-the-terminal-for-bb/) (Connor Adams, Oct 20 2026). He tried steering agents from his phone and stopped. "I gave up on mobile in the end, because I was constantly steering agents while out with family."

---

## 9. The human side

**Agents make it easy to feel busy. The people who use them most are the loudest about slowing down and staying able to explain the work.**

- **Pick one thing.** Thariq: "most of the stuff you're doing wont really matter- what's your P0? what would it look like if you gave it your full attention?" ([X, Oct 19 2026](https://x.com/trq212/status/2112219173288120531)) And: "There's 100% a kind of mania you can get into with coding agents, where it feels like you're getting a lot done and working all the time but nothing is really happening." ([X, Oct 29 2026](https://x.com/trq212/status/2115937378674372783))
- **Small steps, with people.** Kent Beck: "AI wants big batches, trust wants small verified steps." And "everybody is going to push you into solo AI development, and it is a huge mistake." ([Oct 30 2026](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint))
- **The whiteboard defense.** Mitchell: "I should be able to pull you aside at any moment and ask you to explain any customer-facing system you've shipped." For prototypes: "Generate 100% of it and understand none of it." ([X, Sep 16 2026](https://x.com/mitchellh/status/2100249348345057389))
- **Watch your own skills.** Kieran: "I'm shipping more than I ever have, but I think my brain has gotten softer." ([Sep 8 2026](https://every.to/source-code/to-read-or-not-to-read-the-code)) Kent: "Let the genie carry the toil. Leave me my struggle. I need it." ([X, Oct 20 2026](https://x.com/KentBeck/status/2112601742336479716))
- **Write your own words.** Lauren: "i never let agents write for me." ([X, Oct 13 2026](https://x.com/poteto/status/2109885001584292091))


**More to watch and read:**

- [AI Promised Less Work. I Have Never Worked More.](https://oioannou.com/blog/ai-promised-less-work/) (Orestis Ioannou, Oct 27 2026). "For now, I am noticing that being able to do more keeps turning into doing more."
- [Agentic Alienation](https://www.lorenstew.art/blog/agentic-alienation/) (Loren Stewart, Sep 10 2026). Keep the work you care about for yourself, and ask: "When have I done enough?"
- [Lingering while the agent runs](https://seanvoisen.com/thinking/2026-10-24-lingering-while-the-agent-runs/) (Sean Voisen, Oct 24 2026). Read what the agent just wrote instead of starting another task. "Run multiple agents, but work only on one project at a time."

---

## Where they disagree

- **Model-on-model review.** Boris and steipete review every PR or commit with a model. Lauren calls adversarial review "mostly a waste of tokens." Jesse and Kieran sit in between: keep it, but calm it down.
- **Reading the code.** Mitchell wants you able to defend anything customer-facing; Simon reviews every agent PR. Van Horn: "I still never read the plans." Huntley no longer thinks readable code is the goal: "I no longer think that's the goal." ([Oct 2 2026](https://ghuntley.com/readable/)) Kieran, who stopped reading code earlier, is now asking whether to start again.
- **Planning.** Thariq and steipete are moving away from Plan mode. Van Horn runs `/ce-plan` on every idea. The common ground: plans live in files the agent reads.
- **Going wide vs. going deep.** Boris, Garry, and Van Horn run many threads and agents. Thariq and Kent say most people should slow down and focus.

---

## Claude Code feature map

Most of these patterns predate the features. People built them by hand; Claude Code now ships native versions of most of them. Checked against the [docs](https://code.claude.com/docs/en/) and changelog as of v2.1.334 (Dec 1, 2026).

| You want to… | Reach for | How to invoke | Topic |
|---|---|---|---|
| Stop approving every tool call | **Auto mode** (now the default) | On by default since v2.1.283; `Shift+Tab` cycles auto → Manual → Edit automatically → Plan | [7](#7-long-running-and-parallel-work) |
| Plan a risky change before any edits | **Plan mode** | `Shift+Tab` to Plan, or `/plan` | [1](#1-prompting-and-planning) |
| Match thinking to the task | **Effort levels** | `/effort low`, `medium`, `high` | [2](#2-effort-and-model-choice) |
| Let it run unattended until a condition holds | **`/goal`** + auto mode | `/goal <verifiable condition>` | [5](#5-validation), [7](#7-long-running-and-parallel-work) |
| Run a side task without flooding context | **Subagents** | Ask Claude to create one, or define it in `.claude/agents/`; `/subtask <task>` forks one with your full conversation | [3](#3-instructions-and-skills) |
| Hand off several independent tasks and monitor them | **Agent view** *(research preview)* | `claude agents` (each session moves to its own worktree before editing); `/background` detaches the current one | [7](#7-long-running-and-parallel-work) |
| Coordinate workers that talk to each other | **Agent teams** *(experimental)* | `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`, then ask Claude to form a team | [7](#7-long-running-and-parallel-work) |
| Let separate sessions share findings | **Cross-session messaging** | Claude uses `SendMessage` / `ListAgents` across local, remote, and cloud sessions | [7](#7-long-running-and-parallel-work) |
| Run 50–500 agents on an audit, migration, or deep research | **Dynamic workflows** | `ultracode: <task>`, `/deep-research`, `/effort ultracode`, or `claude --effort ultracode`; watch with `/workflows` (on Pro, enable in `/config`) | [7](#7-long-running-and-parallel-work) |
| Cut round trips when a task needs many tool calls | **Code Mode** *(experimental)* | `CLAUDE_CODE_EXPERIMENTAL_CODE_MODE=1` (v2.1.323+, terminal only): Claude writes one JavaScript script that calls the tools in a single round trip | [8](#8-where-you-work) |
| Hand Claude an ongoing stream of related tasks | **Projects** *(public beta)* | Projects sidebar at claude.ai/code or in Desktop; one conversation starts parallel cloud threads | [7](#7-long-running-and-parallel-work) |
| Get PRs reviewed, fixed, and approved | **Claude Ship** *(beta, Team & Enterprise)* | Turn it on for your GitHub org; `/ship` runs a review and fixes on your own PR locally | [6](#6-code-review) |
| Keep parallel sessions from clobbering each other | **Worktrees**, or **`/batch`** for 5–30 PRs | `claude -w` / `--worktree`; `/batch <change>` | [7](#7-long-running-and-parallel-work) |
| Poll for a change *during* a session | **`/loop`** | `/loop 5m <prompt>`, or `/loop <prompt>` self-paced | [7](#7-long-running-and-parallel-work) |
| Run recurring work with **no** session open | **Cloud scheduled tasks** (formerly routines) *(research preview)* | `/schedule`: on a cron, an API call, a GitHub event, or once at a set time | [4](#4-an-agent-friendly-codebase) |
| Make knowledge carry across sessions | **`CLAUDE.md` / `AGENTS.md`** (Claude Code reads both) | A file at repo root | [3](#3-instructions-and-skills) |

**Coordinating many agents** comes down to three questions ([official guide](https://code.claude.com/docs/en/agents)): *who coordinates* (you → agent view or Projects · Claude in one chat → subagents · a lead → agent teams · a script → dynamic workflows), *do the workers talk to each other* (agent teams, or any sessions you run via cross-session messaging), and *do they touch the same files* (if so, isolate them with worktrees).

> **Status, Dec 2026:** Plan mode, auto mode, `/goal`, `/loop`, subagents, and worktrees are stable. Agent view and cloud scheduled tasks are research preview; agent teams and Code Mode are experimental; Projects is public beta; Claude Ship is beta. **Removed:** ultraplan (v2.1.222) and the `/agents` setup wizard (v2.1.198). Running many agents multiplies token use.

---

## The people

| Who | Known for | Their signature move this fall | Main topics |
|-----|-----------|------|------|
| [Boris Cherny](https://x.com/bcherny) | Creator of Claude Code (Anthropic) | Talk to Claude like a coworker; let Projects and Claude Ship do the juggling | [1](#1-prompting-and-planning), [5](#5-validation), [6](#6-code-review) |
| [Thariq Shihipar](https://x.com/trq212) | Ex-Claude Code team; joined OpenAI Nov 25 | Pick the effort level per step; work on one thing | [2](#2-effort-and-model-choice), [9](#9-the-human-side) |
| [Simon Willison](https://simonwillison.net) | Co-creator of Django | Agents open the PRs; he gives them senses and a sandbox | [6](#6-code-review), [7](#7-long-running-and-parallel-work) |
| [Peter Steinberger](https://github.com/steipete/agent-scripts) (steipete) | Creator of OpenClaw; at OpenAI | Claude specs and checks; Codex builds and reviews every commit | [2](#2-effort-and-model-choice), [6](#6-code-review) |
| [Geoffrey Huntley](https://ghuntley.com) | Inventor of the Ralph loop | Never type code; loops in throwaway machines, held by deterministic checks | [3](#3-instructions-and-skills), [5](#5-validation), [7](#7-long-running-and-parallel-work) |
| [Matt Pocock](https://github.com/mattpocock/skills) | `mattpocock/skills` (337k★) | Align first, then make the repo cheap for agents to read | [4](#4-an-agent-friendly-codebase) |
| [Jesse Vincent](https://blog.fsck.com) | Creator of Superpowers (331k★) | Install a process; give side jobs their own agent | [3](#3-instructions-and-skills), [6](#6-code-review) |
| [Armin Ronacher](https://lucumr.pocoo.org) | Creator of Flask; founder of Earendil; works on Pi | Stay in the loop, in your own harness | [2](#2-effort-and-model-choice), [7](#7-long-running-and-parallel-work) |
| [Kent Beck](https://newsletter.kentbeck.com) | Creator of TDD & XP | Small verified steps, done with people | [9](#9-the-human-side) |
| [Mitchell Hashimoto](https://x.com/mitchellh) | Creator of HashiCorp & Ghostty | The "whiteboard defense" | [9](#9-the-human-side) |
| [Kieran Klaassen](https://github.com/EveryInc/compound-engineering-plugin) | Every; compound-engineering plugin (26k★) | Cheaper workers for planned work; his own brain in the loop | [2](#2-effort-and-model-choice), [9](#9-the-human-side) |
| [Matt Van Horn](https://github.com/mvanhorn/last30days-skill) | `last30days` (79k★) | Claude Code is the boss; Codex does the work | [1](#1-prompting-and-planning), [2](#2-effort-and-model-choice) |
| [Lauren Tan](https://x.com/poteto) (poteto) | Grok Bot at SpaceXSI; creator of [pstack](https://github.com/cursor/plugins/tree/main/pstack) | Agents do the right thing by default; prove it, don't debate it | [4](#4-an-agent-friendly-codebase), [5](#5-validation), [6](#6-code-review) |
| [Garry Tan](https://github.com/garrytan/gstack) | CEO of Y Combinator; gstack (143k★) | Delete what the new model doesn't need; Capy for fix waves | [3](#3-instructions-and-skills), [7](#7-long-running-and-parallel-work) |

Several people here now work mainly in Codex, Cursor, or their own harness. They're included because their workflows are documented, distinctive, and transfer to Claude Code. Star counts checked Dec 2, 2026.

---

## Copy-paste artifacts

The runnable bits people shared this fall, in [`/artifacts`](./artifacts):

- **Matt Pocock**: [three prompts: /retro, the 5k-token hook, comment cleanup](./artifacts/matt-pocock-prompts.md)
- **Lauren Tan**: [her prompts](./artifacts/lauren-tan-prompts.md) · [the overnight contract](./artifacts/lauren-tan-overnight-contract.md)
- **Garry Tan**: [the methodology-appendix skill](./artifacts/garry-tan-methodology-appendix.md)
- **Thariq Shihipar**: [the effort loop](./artifacts/thariq-shihipar-effort-loop.md)
- **Geoffrey Huntley**: [loop guardrails](./artifacts/geoffrey-huntley-loop-guardrails.md)

---

## Contributing

Know a great, *publicly documented* workflow we're missing, or spotted something out of date? Open a PR. The bar: a real practitioner, a primary source (their post, talk, or repo) from the **last three months**, and a clear place in one of the topics. See [CONTRIBUTING.md](./CONTRIBUTING.md).

Candidates we'd love help with: DHH (37signals' agent-first switch), Steve Yegge (Gas Town and what came after), Dax Raad (OpenCode), Josh Bleecher Snyder ("send out a scout").

## A note on sourcing

Every idea is summarized from the person's own public writing, talks, or repos, and links back to the source with a date. Only sources from the three months before the "Last updated" date count. Summaries are our paraphrase; quotes are verbatim. Several people here now work at companies that compete with Anthropic; entries describe their workflows neutrally. If you're featured and want an edit, open an issue.

## License

MIT for the curation and structure. Linked content belongs to its authors.
