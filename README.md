# Agentic Coding Workflows

> Approaches people use with Claude Code, Codex, and other coding agents, grouped by topic. Each one says who uses it, why it helps, and links to where they said it.

**Last updated: December 2, 2026.** Only sources from **September 2 to December 2, 2026** count. Older material is out, even when it's famous.

**Topics:** 1. [The human side](#1-the-human-side) · 2. [Prompting and planning](#2-prompting-and-planning) · 3. [Effort and model choice](#3-effort-and-model-choice) · 4. [Instructions and skills](#4-instructions-and-skills) · 5. [An agent-friendly codebase](#5-an-agent-friendly-codebase) · 6. [Validation](#6-validation) · 7. [Code review](#7-code-review) · 8. [Long-running and parallel work](#8-long-running-and-parallel-work) · 9. [Where you work](#9-where-you-work)

**Also:** [Where they disagree](#where-they-disagree) · [Copy-paste artifacts](#copy-paste-artifacts)

---

## 1. The human side

Agents make it easy to stay busy without getting much done. These approaches help you choose what matters, keep your own skills, and know when to stop.

**Pick one thing to focus on**
- **Who:** Thariq Shihipar, Sean Voisen
- **Why it helps:** running many agents feels productive even when it isn't. Thariq: "There's 100% a kind of mania you can get into with coding agents, where it feels like you're getting a lot done and working all the time but nothing is really happening." ([X, Oct 29 2026](https://x.com/trq212/status/2115937378674372783)) His question: "what's your P0? what would it look like if you gave it your full attention?" ([X, Oct 19 2026](https://x.com/trq212/status/2112219173288120531)) Voisen's rule: "Run multiple agents, but work only on one project at a time." ([Oct 24 2026](https://seanvoisen.com/thinking/2026-10-24-lingering-while-the-agent-runs/))

**Take small, checked steps, with other people**
- **Who:** Kent Beck
- **Why it helps:** you can trust a small change you've checked. A huge batch you can't. "AI wants big batches, trust wants small verified steps." He also warns that "everybody is going to push you into solo AI development, and it is a huge mistake." ([Oct 30 2026](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint))

**Only ship what you can explain**
- **Who:** Mitchell Hashimoto
- **Why it helps:** someone will ask you how it works. "I should be able to pull you aside at any moment and ask you to explain any customer-facing system you've shipped." Prototypes are the exception: "Generate 100% of it and understand none of it." ([X, Sep 16 2026](https://x.com/mitchellh/status/2100249348345057389))

**Keep some of the hard work for yourself**
- **Who:** Kieran Klaassen, Kent Beck, Lauren Tan
- **Why it helps:** skills fade when you stop using them. Kieran: "I'm shipping more than I ever have, but I think my brain has gotten softer." ([Sep 8 2026](https://every.to/source-code/to-read-or-not-to-read-the-code)) Kent: "Let the genie carry the toil. Leave me my struggle. I need it." ([X, Oct 20 2026](https://x.com/KentBeck/status/2112601742336479716)) Lauren still does her own writing: "i never let agents write for me." ([X, Oct 13 2026](https://x.com/poteto/status/2109885001584292091))

**Decide when you're done**
- **Who:** Orestis Ioannou, Loren Stewart
- **Why it helps:** extra capacity tends to turn into extra work. Ioannou: "For now, I am noticing that being able to do more keeps turning into doing more." ([Oct 27 2026](https://oioannou.com/blog/ai-promised-less-work/)) Stewart's question: "When have I done enough?" ([Sep 10 2026](https://www.lorenstew.art/blog/agentic-alienation/))

---

## 2. Prompting and planning

Prompts got simpler. Most of the effort now goes into making sure you and the agent agree before it starts.

**Say what you want, how hard to try, and how to check**
- **Who:** Boris Cherny
- **Why it helps:** the agent knows what "done" looks like. "Talk to Claude the way you would a coworker. There's no secret to prompting." Tell it the task, how much effort to spend, and "How it should verify that it did the right thing." ([X, Oct 6 2026](https://x.com/bcherny/status/2107565388250874193))

**Let the agent interview you first**
- **Who:** Thariq Shihipar, Matt Pocock, Szymon Chmal
- **Why it helps:** gaps show up before any code exists. Thariq starts by "getting the model to interview me" ([X, Sep 25 2026](https://x.com/trq212/status/2103576349499855160)). Pocock runs `/grill-with-docs` before big changes ([X, Nov 18 2026](https://x.com/mattpocockuk/status/2123098316867051991)). Chmal adds a second check: "Then give the plan to a fresh agent without the conversation and ask where it would get stuck." ([Nov 6 2026](https://www.callstack.com/blog/building-a-software-factory-write-specs-an-agent-can-build-from))

**Ask it to restate your goal**
- **Who:** Lauren Tan
- **Why it helps:** you catch a misunderstanding in one reply instead of one wrong PR. Her most-used prompt: "restate in your own words what you think my goals are and what the problem i'm trying to solve is" ([X, Sep 29 2026](https://x.com/poteto/status/2104744961904394699))

**Ask for more than feels reasonable**
- **Who:** Lauren Tan
- **Why it helps:** when the agent can prove its work, a big ask costs little. "your prompts should feel a little delusional," like "turn every bug we've ever fixed into a property test." ([X, Nov 28 2026](https://x.com/poteto/status/2126754224843473374))

**Write plans for the agent, not for yourself**
- **Who:** Matt Van Horn
- **Why it helps:** the plan is a file the agent can follow and check against. "The moment I have an idea, it's /ce-plan." And: "I still never read the plans. Plans are for agents." ([Oct 5 2026](https://x.com/mvanhorn/status/2107139054907388097))

**Skip Plan mode**
- **Who:** Thariq Shihipar, Peter Steinberger, Ayman Nadeem
- **Why it helps:** newer models plan well on their own, so a separate planning step adds little. Thariq: "I don't think the models need plan mode anymore." ([X, Sep 23 2026](https://x.com/trq212/status/2102813194196758746)) steipete's rule: "Create or enter a plan only when the user explicitly asks for one; otherwise proceed directly." ([AGENTS.MD, Oct 2026](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD)) Nadeem plans in short rounds with the agent instead of one long spec ([Sep 24 2026](https://www.aymannadeem.com/artificial/intelligence,/developer/tools/2026/09/24/plan-mode-is-dead.html)).

**In Claude Code:** Plan mode (`Shift+Tab` or `/plan`) still ships. `/goal <condition>` turns "how to check" into a finish line. **Artifact:** [Lauren Tan's prompts](./artifacts/lauren-tan-prompts.md)

---

## 3. Effort and model choice

Medium effort covers most work. High effort and bigger models are for checking and for hard edge cases.

**Build on low or medium, verify on high**
- **Who:** Thariq Shihipar, Kieran Klaassen, Matt Pocock
- **Why it helps:** you pay for deep thinking only where it finds bugs. Thariq runs "a loop of getting the model to interview me then implementing on low/medium effort, reviewing what it built, and then running verification on high effort." ([X article, Sep 25 2026](https://x.com/trq212/status/2103576349499855160)) Kieran: "Higher effort goes deeper, not wider." ([X, Sep 22 2026](https://x.com/kieranklaassen/status/2102437874696380671)) The first mistake on Pocock's list: "Your effort level is too high" ([X, Oct 13 2026](https://x.com/mattpocockuk/status/2109973273924579720)).

**Raise effort before you switch models**
- **Who:** Anthropic, Lydia Hallie, Nate Herk
- **Why it helps:** effort is a cheaper dial than the model. "Before you move models, try adjusting your effort level." Running every task at low and redoing only the failures at high passed about 97% for $0.17 a task. Running everything at high passed 95.3% for $0.29. ([Anthropic, Nov 9 2026](https://claude.dev/blog/which-claude-model-should-you-build-with/)) Changing effort mid-session is free: "Switching effort mid-session on Opus 5.5 doesn't break your prompt cache" (Lydia Hallie, [X, Sep 22 2026](https://x.com/lydiahallie/status/2102513987699212344), needs v2.1.280+). Herk built [the same app at every effort level](https://www.youtube.com/watch?v=QCkHIyEPIYo), and the most expensive run wasn't the best (video, Sep 24 2026).

**One model plans and checks, another writes the code**
- **Who:** Peter Steinberger, Matt Van Horn
- **Why it helps:** judgment stays with the model you trust most, and the typing goes to whichever one has capacity. steipete's `codex-first` skill: "Keep specification, judgment, and verification in Claude." ([Nov 2026](https://github.com/steipete/agent-scripts/blob/main/skills/codex-first/SKILL.md)) Van Horn: "Claude Code writes the prompt, Codex does the work, and Claude Code checks it." ([Oct 5 2026](https://x.com/mvanhorn/status/2107139054907388097))

**Use cheap models once the plan is clear**
- **Who:** Kieran Klaassen, Geoffrey Huntley
- **Why it helps:** the hard thinking is already done, and a compiler or tests catch the small mistakes. Kieran's plugin can "run fully specified units on cheaper worker models" ([v3.38.0, Nov 11 2026](https://github.com/EveryInc/compound-engineering-plugin/releases)). Huntley runs "a mix of GPT 6.1 sol on no or low reasoning, and GLM/Kimi," with a strict compiler as the check ([Oct 2 2026](https://ghuntley.com/readable/)).

**In Claude Code:** `/effort low`, `medium`, or `high`; `/effort status` shows the current level. **Artifact:** [The effort loop](./artifacts/thariq-shihipar-effort-loop.md)

---

## 4. Instructions and skills

Each new model makes some instructions useless. People now write fewer of them and rewrite them often.

**Delete instruction files after each model release**
- **Who:** Geoffrey Huntley, Garry Tan, Lydia Hallie, Lance Martin
- **Why it helps:** rules written for weaker models now get in the way, and every line costs tokens. Huntley: `AGENTS.md` and most skills "should be deleted after every model release, or at least every couple of months, and redone." ([Oct 16 2026](https://ghuntley.com/toronto/)) Garry removed his `/investigate` skill "because Opus 5.5 does it better without it." ([X, Nov 7 2026](https://x.com/garrytan/status/2118920030243139596)) Two Anthropic talks cover what to remove: Hallie's [Rethinking Claude Code Best Practices](https://www.youtube.com/watch?v=vlfCjWuv4es) (video, Nov 11 2026) and Martin's [Your Old Prompts Are Making Claude Worse](https://www.youtube.com/watch?v=ys6YQ2yfBpM) (video, Nov 6 2026).

**Test skills with evals**
- **Who:** Garry Tan
- **Why it helps:** you find out whether a skill still helps instead of guessing. "Eval-driven development loops for agent skills is necessary." ([X, Nov 7 2026](https://x.com/garrytan/status/2118920030243139596)) A month earlier he "deleted about a thousand lines of markdown from gstack" ([X, Oct 3 2026](https://x.com/garrytan/status/2106298398441951497)).

**Keep skills and their descriptions short**
- **Who:** Matt Pocock, OpenAI
- **Why it helps:** long instruction files crowd out the actual task. Pocock's mistake list includes "Your skills are too long" and "You've overloaded your global steering files." ([X, Oct 13 2026](https://x.com/mattpocockuk/status/2109973273924579720)) OpenAI's guide: skill descriptions "should be as short as possible while making it clear when the model should use them" ([Sep 11 2026](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)).

**Share only the rules several people need**
- **Who:** TeamRetro
- **Why it helps:** the team's shared file stays small. Five developers pooled 444 private memory entries. "A rule earns promotion when two or more people wrote it down independently." ([Sep 23 2026](https://www.teamretro.com/blog/claude-md-for-teams/))

**Make a skill set a default**
- **Who:** Garry Tan, Jesse Vincent
- **Why it helps:** the agent does the right thing without being asked each time. Garry's `methodology-appendix` skill ends every data-backed memo with the exact queries and rebuild steps, "Appended by default, without asking." ([X, Nov 17 2026](https://x.com/garrytan/status/2122586989082059129)) Jesse's toolsmith plugin tells the main session to "hand that work off to a toolsmith subagent" instead of building helper tools itself ([Nov 17 2026](https://blog.fsck.com/2026/11/17/toolsmith/)).

**In Claude Code:** it reads both `CLAUDE.md` and `AGENTS.md`; skills live in `.claude/skills/`; MCP servers can now ship their own skills ([Boris, X, Nov 24 2026](https://x.com/bcherny/status/2125292098165612585)). **Artifact:** [Garry Tan's methodology-appendix skill](./artifacts/garry-tan-methodology-appendix.md)

---

## 5. An agent-friendly codebase

Agents copy what's already in the repo. Fixing the repo improves every future session.

**Fix the environment instead of correcting the agent**
- **Who:** Lauren Tan
- **Why it helps:** a fix in the code lasts, while a correction in chat is gone next session. "categorically eliminate problems through code and you won't need to think about it again." ([X, Oct 16 2026](https://x.com/poteto/status/2111133080526495985)) Her `/correct` skill looks for mistakes you keep correcting and "fixes it with architecture, types, and checks." ([X, Oct 4 2026](https://x.com/poteto/status/2106542593656111276))

**Turn written rules into checks**
- **Who:** Guillermo Rauch, Dan Vega, Takuya Matsuyama
- **Why it helps:** an agent can skip a rule in `AGENTS.md`, but it can't skip a failing build. Rauch's `gdp-ts` makes the type checker block any call that skips an auth check. Agents "*thrive* in tight loops with hard constraints that would frustrate us." ([X, Oct 5 2026](https://x.com/rauchg/status/2107119811444748555)) Vega turns `AGENTS.md` rules into tests ([video, Nov 23 2026](https://www.youtube.com/watch?v=meQlaQiM6jY)). Matsuyama grouped code by feature, let lint enforce the borders, and [fixed 55 bugs in a week](https://www.devas.life/how-i-fixed-55-bugs-in-a-week-by-making-my-monorepo-more-agent-friendly/) (Nov 20 2026).

**Find where agents get lost**
- **Who:** Matt Pocock
- **Why it helps:** every slow search costs tokens on every future task. His `/retro` prompt reads your last 10 sessions and finds the slow spots. "Improving navigability is such an underrated way to save tokens." ([X, Oct 2 2026](https://x.com/mattpocockuk/status/2105951409887949107))

**Cap file size and remove comments**
- **Who:** Matt Pocock
- **Why it helps:** small files are cheap to read, and agents copy the hacks that comments excuse. His pre-commit hook blocks files over 5,000 tokens: "The simplest investment I ever made in my codebase." ([X, Oct 18 2026](https://x.com/mattpocockuk/status/2111708560715292675)) He then sorted every comment, deleted or moved it, and added a lint rule: "I'm sold - comments considered harmful" ([X, Nov 20 2026](https://x.com/mattpocockuk/status/2123798388227403983))

**Delete old code and useless tests**
- **Who:** Peter Steinberger, Geoffrey Huntley
- **Why it helps:** agents copy whatever patterns they find, dead ones included. steipete's rule: "Fix/refactor: delete old path by default." ([AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD)) OpenClaw "deleted around 400k LOC of its own tests without much change in code coverage." ([X, Sep 24 2026](https://x.com/steipete/status/2103147927313199260)) Huntley runs cleanup as "a janitorial Roomba task" on a schedule ([X, Oct 16 2026](https://x.com/geoffreyhuntley/status/2111161924683456867)).

**Artifact:** [Pocock's three prompts: /retro, the 5k-token hook, comment cleanup](./artifacts/matt-pocock-prompts.md)

---

## 6. Validation

The agent should prove its work before you look at it. Checks that give the same answer every time beat a model reading code.

**Give the agent a way to check its own work**
- **Who:** Anthropic's Claude Code team, Lauren Tan, Simon Willison, Daniel Lockyer
- **Why it helps:** it finds its own mistakes before you do. Lockyer: "I'd say ~75% of my issues with AI coding disappeared once I gave my agent the ability to verify its own work" ([X, Oct 12 2026](https://x.com/DanielLockyer/status/2109726478154015111)) Anthropic gives each repo a `verify` skill that starts and drives the app ([Nov 16 2026](https://claude.dev/blog/how-the-claude-code-team-thinks-about-verification/); [video](https://www.youtube.com/watch?v=mQZB0l-rhxE)). Lauren's pstack has a `/create-verification-skill` ([X, Oct 12 2026](https://x.com/poteto/status/2109436202554372476)). Simon gave Claude Code live microphones to track down a mystery beep ([Nov 9 2026](https://simonwillison.net/2026/Nov/9/mysterious-beeps/)).

**Prefer checks that give the same answer every time**
- **Who:** Geoffrey Huntley
- **Why it helps:** tests and type checkers don't change their minds; a model reviewer can. "The best way to stop it closing on bad output is deterministic checks. These aren't skills. This is engineering again." ([Nov 11 2026](https://ghuntley.com/answer/)) Strict types become "compiler errors that the LLM picks up and fixes automatically, every loop." ([Oct 2 2026](https://ghuntley.com/readable/))

**Keep the check out of the agent's reach**
- **Who:** Anthropic's Claude Code team
- **Why it helps:** otherwise the agent can pass by weakening the test. "If a change can modify the check that judges it, the check is broken." If a check still fails after three rounds, Claude stops and calls a person. ([Nov 16 2026](https://claude.dev/blog/how-the-claude-code-team-thinks-about-verification/))

**Use formal proofs where bugs hide**
- **Who:** Boris Cherny, Lauren Tan, Kent Beck
- **Why it helps:** a proof covers every possible state, not only the cases you thought to test. Boris used Opus 5.5 with Lean, a proof language, on the Claude Agent SDK: "A couple short prompts = 16 PRs fixing various bugs and race conditions." ([X, Sep 22 2026](https://x.com/bcherny/status/2102543349102338309)) Lauren's `/statechart` skill found "2 real bugs" ([X, Oct 29 2026](https://x.com/poteto/status/2115880102601101414)). Kent's September post: "Formal Methods Pay Off" ([Sep 17 2026](https://newsletter.kentbeck.com/p/formal-methods-pay-off), mostly paywalled).

**Don't measure by test count**
- **Who:** Peter Steinberger, Ray Fernando
- **Why it helps:** tests that restate the code always pass and catch nothing. steipete: "Modern models just love writing tests for every tiny change, even if they aren't useful." ([X, Sep 24 2026](https://x.com/steipete/status/2103147927313199260)) Fernando: "Most of them restate the code they were written after, so they always pass and catch almost nothing." He shares a prompt to delete them ([X, Sep 24 2026](https://x.com/RayFernando1337/status/2102927565778522610)).

**In Claude Code:** hooks can run your checks on every edit; `/goal` keeps working until a check passes.

---

## 7. Code review

Match review to risk, and don't let models argue in loops.

**Review by risk**
- **Who:** Anthropic's Claude Code team, Alex Grebenyuk
- **Why it helps:** people spend their time on the changes that can do damage. At Anthropic, low-risk changes need no human reviewer, medium needs one, and high needs two. "An agent's approval never counts as a person's, either." ([Oct 15 2026](https://claude.dev/blog/solving-code-review-at-anthropic/); talk: [How Anthropic Merges 30,000 Code Changes a Day](https://www.youtube.com/watch?v=AnsXWH2_EBU), Oct 28 2026) Grebenyuk has the agent attach proof and a risk rating to each PR ([Bring Receipts, Oct 29 2026](https://kean.blog/post/pr-reviews-are-for-humans)).

**Run a review on every change**
- **Who:** Boris Cherny, Peter Steinberger
- **Why it helps:** a second reader catches what the author missed. Boris: Claude Code Review "runs on all of my PRs, and catches almost every bug." ([X, Oct 16 2026](https://x.com/bcherny/status/2111158313463525518)) It's now part of **Claude Ship**, which also pushes fixes and checks approvals against your team's policy ([X, Nov 23 2026](https://x.com/bcherny/status/2124961485801836573)). steipete uses a different model: "Always prefer Codex for autoreview, independent of environment." ([AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD))

**Stop review loops**
- **Who:** Jesse Vincent, Kieran Klaassen, Lauren Tan
- **Why it helps:** two models can trade nitpicks forever. Jesse changed his reviews to "converge rather than work themselves into aggressive review loops" ([Sep 21 2026](https://blog.fsck.com/2026/09/21/superpowers-6.4/)). Kieran's plugin says to "reserve adversarial passes for material risks" ([v3.37.0, Nov 8 2026](https://github.com/EveryInc/compound-engineering-plugin/releases)). Lauren dropped them: "i now consider adversarial reviews mostly a waste of tokens," because "agents tend to just get lost in the nitpicks and yagnis." ([X, Nov 3 2026](https://x.com/poteto/status/2117437607940681849))

**Make the PR easy for a person to read**
- **Who:** Simon Willison, Matt Pocock
- **Why it helps:** the reviewer sees the decision first and opens the details only if needed. Simon folds the agent's long write-up into a collapsed `<details>` block, with a short summary on top ([Nov 9 2026](https://simonwillison.net/2026/Nov/9/details-summary/)). Pocock lists "You're doing too much human review" as a mistake ([X, Nov 18 2026](https://x.com/mattpocockuk/status/2123098316867051991)).

**In Claude Code:** Claude Ship (beta, Team and Enterprise); `/ship` runs a review and fixes on your own PR.

---

## 8. Long-running and parallel work

Long runs work when there's a finish line, a sandbox, and checks. Without them, they burn money.

**Write down what "done" means before you leave**
- **Who:** Lauren Tan, Anthropic
- **Why it helps:** the agent knows when to stop and what to do if it's stuck. Lauren's overnight contract has the goal, "done means…" conditions, a fresh worktree, a decision log, and an escape hatch ([pstack guide ch. 7](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/07-overnight.md)). Anthropic's cloud guide: "Write each task as a self-contained ticket that states what's wrong, what done looks like, and how to prove it." ([Oct 6 2026](https://claude.dev/blog/claude-code-in-the-cloud/))

**Use a throwaway machine, and take abilities away**
- **Who:** Geoffrey Huntley, Simon Willison
- **Why it helps:** a mistake can't reach production or your secrets. Huntley gives his loops sudo, but "do not run agents with Nix as root on production hosts, and do not connect agents to production databases. Ever." His git can't force-push: "The best way to stop a model from doing something is to remove its ability to do it." ([Nov 11 2026](https://ghuntley.com/answer/)) Simon keeps the agent outside the sandbox where its code runs, so secrets never reach it ([Nov 17 2026](https://simonwillison.net/2026/Nov/17/external-sandboxes-for-coding-agents/)).
- **Watch out:** never start an agent in `~/Downloads`. A website can drop a fake `AGENTS.md` or `CLAUDE.md` there without a click. "In our testing, Claude followed through on this about 50% of the time." ([Forever Security, Oct 22 2026](https://forever.security/blog/hijacking-ai-agents-via-downloads-folder))

**Cap how far ahead it can get**
- **Who:** Matt Adams
- **Why it helps:** agents open PRs faster than you can review them. "The three-PR cap kept the agent from getting further ahead than I could review." ([Sep 28 2026](https://www.matt-adams.co.uk/ai/security/2026/09/28/agent-github-backlog-overnight.html))

**Use one agent when one will do**
- **Who:** Jesse Vincent, Anthropic
- **Why it helps:** more agents means more cost and more handoffs. With a strong model, Jesse found running a plan in one session "about twice as fast and half as expensive" as a subagent per task ([Sep 21 2026](https://blog.fsck.com/2026/09/21/superpowers-6.4/)). Anthropic's 1,000-agent run found that "Agents tend to give up on hard problems and misjudge their difficulty." ([Nov 9 2026](https://claude.dev/blog/safely-scaling-multi-agent-teams-with-fable-5-2/))

**Let a tool juggle the threads**
- **Who:** Boris Cherny, Garry Tan
- **Why it helps:** you stop tracking sessions by hand. Boris: "I stopped managing sessions. I just send thoughts as they come, Claude splits them into threads, and the project remembers how I work." ([X, Sep 17 2026](https://x.com/bcherny/status/2100669598995816511)) Garry uses [Capy](https://capy.ai) for "fix waves on outstanding issues/PRs" ([X, Sep 15 2026](https://x.com/garrytan/status/2099964487667454097)).

**What happens without these:** Armin Ronacher ran an unattended "software factory" for 35 hours. "it burned around 1B tokens for a total of around 1200 USD in raw API costs," and "the factory has delivered absolutely nothing of value." ([Sep 7 2026](https://lucumr.pocoo.org/2026/9/7/astra-why/)) For a fuller rule set, see Dex Horthy's [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk) (video, Nov 23 2026).

**In Claude Code:** `/goal` + auto mode, `/loop`, worktrees (`claude -w`), Projects, agent view (`claude agents`), cloud sessions, `/schedule`, dynamic workflows. **Artifacts:** [The overnight contract](./artifacts/lauren-tan-overnight-contract.md) · [Huntley's loop guardrails](./artifacts/geoffrey-huntley-loop-guardrails.md)

---

## 9. Where you work

The engine is the same everywhere. What changes is where the work runs and where you steer it from.

**Run many sessions in the desktop app**
- **Who:** Thariq Shihipar, Boris Cherny, Juan Andrés Núñez
- **Why it helps:** you can see every session and its changes side by side. Thariq called Claude Code Desktop "almost like a v2" ([X, Oct 14 2026](https://x.com/trq212/status/2110463962877989276)). Boris says Projects is "where I do a ton of my coding now." ([X, Sep 17 2026](https://x.com/bcherny/status/2100669598995816511)) Núñez, a long-time Vim user, moved over: "Anthropic is putting more care into the desktop app than into the terminal." ([Nov 21 2026](https://wmedia.es/en/writing/claude-code-desktop-leaving-the-terminal))

**Steer from your phone, with limits**
- **Who:** Simon Willison, Connor Adams
- **Why it helps:** quick decisions don't need a desk. Simon started a project "using Claude Code Cloud via my iPhone" ([Nov 9 2026](https://simonwillison.net/2026/Nov/9/mysterious-beeps/)). Adams set a limit: "I gave up on mobile in the end, because I was constantly steering agents while out with family." ([Oct 20 2026](https://connoradams.co.uk/blog/leaving-the-terminal-for-bb/))

**Use your own harness**
- **Who:** Armin Ronacher, Peter Steinberger, Garry Tan
- **Why it helps:** no vendor can change what your tools can do. A harness is the program that runs the model and its tools. Armin works in Pi. steipete: "Another reason why you wanna use your own harness and not one where companies change what you can or can't do at will." ([X, Oct 30 2026](https://x.com/steipete/status/2116153238563242385)) Garry uses three and shares one memory across them: "Claude, Codex and Capy can now share one memory" ([X, Oct 23 2026](https://x.com/garrytan/status/2113666998442024989)).

**Which surface to use**

| Situation | Use |
|---|---|
| Needs my local tools, scripting, the [Agent SDK](https://code.claude.com/docs/en/headless), or Code Mode | **CLI** |
| Sensitive code that must stay on my machine | **CLI** or **Remote Control** (both run locally) |
| Should keep running while my laptop is closed | **Cloud session** |
| A repo I haven't cloned | **Cloud session** |
| Start locally, then steer and approve from my phone | **Remote Control** + the mobile app |
| Many independent tasks at once | several cloud sessions, **Projects**, or **agent view** locally |

- **Remote Control** runs the session on your machine; the phone or web is a window into it. Start it with `claude --rc` or `/rc`. ([Docs](https://code.claude.com/docs/en/remote-control))
- **Cloud sessions** run in Anthropic's cloud and keep going after you disconnect. Start one with `claude --cloud "Fix the auth bug in src/auth/login.ts"`, and pull it back with `--teleport`. ([Docs](https://code.claude.com/docs/en/claude-code-on-the-web))

> ⚠️ `--cloud` creates a **cloud** session. `--remote-control` opens a **local** session you can view remotely, and it needs the local `claude` process to keep running.

---

## Where they disagree

- **Model-on-model review.** Boris and steipete review every PR or commit with a model. Lauren calls adversarial review "mostly a waste of tokens." Jesse and Kieran sit in between: keep it, but calm it down.
- **Reading the code.** Mitchell wants you able to defend anything customer-facing; Simon reviews every agent PR. Van Horn: "I still never read the plans." Huntley no longer thinks readable code is the goal: "I no longer think that's the goal." ([Oct 2 2026](https://ghuntley.com/readable/)) Kieran, who stopped reading code earlier, is now asking whether to start again.
- **Planning.** Thariq, steipete, and Nadeem are moving away from Plan mode. Van Horn runs `/ce-plan` on every idea. The common ground: plans live in files the agent reads.
- **Going wide vs. going deep.** Boris, Garry, and Van Horn run many threads and agents. Thariq and Kent say most people should slow down and focus.

---

## Copy-paste artifacts

The runnable pieces people shared this fall, in [`/artifacts`](./artifacts):

- **Matt Pocock**: [three prompts: /retro, the 5k-token hook, comment cleanup](./artifacts/matt-pocock-prompts.md)
- **Lauren Tan**: [her prompts](./artifacts/lauren-tan-prompts.md) · [the overnight contract](./artifacts/lauren-tan-overnight-contract.md)
- **Garry Tan**: [the methodology-appendix skill](./artifacts/garry-tan-methodology-appendix.md)
- **Thariq Shihipar**: [the effort loop](./artifacts/thariq-shihipar-effort-loop.md)
- **Geoffrey Huntley**: [loop guardrails](./artifacts/geoffrey-huntley-loop-guardrails.md)

---

## Contributing

Know an approach we're missing, or spotted something out of date? Open a PR. It needs a primary source (the person's own post, talk, or repo) from the **last three months**. See [CONTRIBUTING.md](./CONTRIBUTING.md).

Every quote is verbatim and every summary links to its source. If you're quoted and want an edit, open an issue.

## License

MIT for the curation and structure. Linked content belongs to its authors.
