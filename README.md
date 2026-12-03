# Agentic Coding Workflows

> How engineers work with Claude Code, Codex, and other coding agents, organized by topic.

**Last updated: December 2, 2026.** All dates below are 2026.

## How to use this

Start with the problem you have, then read that topic.

| If… | Read |
|---|---|
| You're busy all day but not shipping much | [1. The human side](#1-the-human-side) |
| The agent builds the wrong thing | [2. Prompting and planning](#2-prompting-and-planning) |
| Your bill or usage limits are too high | [3. Effort and model choice](#3-effort-and-model-choice) |
| The agent ignores your instructions | [4. Instructions and skills](#4-instructions-and-skills) |
| The agent keeps making the same mistakes | [5. An agent-friendly codebase](#5-an-agent-friendly-codebase) |
| Bugs get past the agent | [6. Validation](#6-validation) |
| PRs pile up faster than you can review them | [7. Code review](#7-code-review) |
| Long or overnight runs go wrong | [8. Long-running and parallel work](#8-long-running-and-parallel-work) |
| You can't decide between terminal, desktop, cloud, or phone | [9. Where you work](#9-where-you-work) |
| Your prompts and `CLAUDE.md` were written for older models | [What you no longer need](#what-you-no-longer-need) |

Each topic lists approaches. Each approach has one line on why it helps, then a table of who uses it and what they said. Pick one, try it on real work, and keep it if it helps. People don't always agree, so see [where they disagree](#where-they-disagree).

---

## 1. The human side

Agents make it easy to stay busy without getting much done. These approaches help you choose what matters, keep your own skills, and know when to stop.

### Pick one thing to focus on

Running many agents feels productive even when it isn't.

| Who | What they said | Source |
|---|---|---|
| Thariq Shihipar | "There's 100% a kind of mania you can get into with coding agents, where it feels like you're getting a lot done and working all the time but nothing is really happening." | [X, Oct 29](https://x.com/trq212/status/2115937378674372783) |
| Thariq Shihipar | "what's your P0? what would it look like if you gave it your full attention?" | [X, Oct 19](https://x.com/trq212/status/2112219173288120531) |
| Sean Voisen | "Run multiple agents, but work only on one project at a time." | [Blog, Oct 24](https://seanvoisen.com/thinking/2026-10-24-lingering-while-the-agent-runs/) |

### Take small, checked steps, with other people

You can trust a small change you've checked. You can't trust a huge batch.

| Who | What they said | Source |
|---|---|---|
| Kent Beck | "AI wants big batches, trust wants small verified steps." | [Newsletter, Oct 30](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint) |
| Kent Beck | "everybody is going to push you into solo AI development, and it is a huge mistake." | same post |

### Only ship what you can explain

Someone will ask you how it works. Prototypes are the exception.

| Who | What they said | Source |
|---|---|---|
| Mitchell Hashimoto | "I should be able to pull you aside at any moment and ask you to explain any customer-facing system you've shipped." | [X, Sep 16](https://x.com/mitchellh/status/2100249348345057389) |
| Mitchell Hashimoto | On prototypes: "Generate 100% of it and understand none of it." | same post |

### Keep some of the hard work for yourself

Skills fade when you stop using them.

| Who | What they said | Source |
|---|---|---|
| Kieran Klaassen | "I'm shipping more than I ever have, but I think my brain has gotten softer." | [Every, Sep 8](https://every.to/source-code/to-read-or-not-to-read-the-code) |
| Kent Beck | "Let the genie carry the toil. Leave me my struggle. I need it." | [X, Oct 20](https://x.com/KentBeck/status/2112601742336479716) |
| Lauren Tan | "i never let agents write for me." | [X, Oct 13](https://x.com/poteto/status/2109885001584292091) |

### Decide when you're done

Extra capacity tends to turn into extra work.

| Who | What they said | Source |
|---|---|---|
| Orestis Ioannou | "For now, I am noticing that being able to do more keeps turning into doing more." | [Blog, Oct 27](https://oioannou.com/blog/ai-promised-less-work/) |
| Loren Stewart | "When have I done enough?" | [Blog, Sep 10](https://www.lorenstew.art/blog/agentic-alienation/) |

---

## 2. Prompting and planning

Prompts got simpler. Most of the effort now goes into making sure you and the agent agree before it starts.

### Say what you want, how hard to try, and how to check

The agent knows what "done" looks like.

| Who | What they said | Source |
|---|---|---|
| Boris Cherny | "Talk to Claude the way you would a coworker. There's no secret to prompting." | [X, Oct 6](https://x.com/bcherny/status/2107565388250874193) |
| Boris Cherny | Tell it the task, the effort, and "How it should verify that it did the right thing." | same post |

### Let the agent interview you first

Gaps show up before any code exists.

| Who | What they do | Source |
|---|---|---|
| Thariq Shihipar | Starts by "getting the model to interview me" | [X, Sep 25](https://x.com/trq212/status/2103576349499855160) |
| Matt Pocock | Runs `/grill-with-docs` before big changes | [X, Nov 18](https://x.com/mattpocockuk/status/2123098316867051991) |
| Szymon Chmal | "Then give the plan to a fresh agent without the conversation and ask where it would get stuck." | [Callstack, Nov 6](https://www.callstack.com/blog/building-a-software-factory-write-specs-an-agent-can-build-from) |

### Ask it to restate your goal

You catch a misunderstanding in one reply instead of one wrong PR.

| Who | What they said | Source |
|---|---|---|
| Lauren Tan | Her most-used prompt: "restate in your own words what you think my goals are and what the problem i'm trying to solve is" | [X, Sep 29](https://x.com/poteto/status/2104744961904394699) |

### Ask for more than feels reasonable

When the agent can prove its work, a big ask costs little.

| Who | What they said | Source |
|---|---|---|
| Lauren Tan | "your prompts should feel a little delusional," like "turn every bug we've ever fixed into a property test." | [X, Nov 28](https://x.com/poteto/status/2126754224843473374) |

### Write plans for the agent, not for yourself

The plan is a file the agent can follow and check against.

| Who | What they said | Source |
|---|---|---|
| Matt Van Horn | "The moment I have an idea, it's /ce-plan." | [X, Oct 5](https://x.com/mvanhorn/status/2107139054907388097) |
| Matt Van Horn | "I still never read the plans. Plans are for agents." | same post |

### Skip Plan mode

Newer models plan well on their own, so a separate planning step adds little.

| Who | What they said | Source |
|---|---|---|
| Thariq Shihipar | "I don't think the models need plan mode anymore." | [X, Sep 23](https://x.com/trq212/status/2102813194196758746) |
| Peter Steinberger | "Create or enter a plan only when the user explicitly asks for one; otherwise proceed directly." | [AGENTS.MD, Oct](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD) |
| Ayman Nadeem | Plans in short rounds with the agent instead of one long spec | [Blog, Sep 24](https://www.aymannadeem.com/artificial/intelligence,/developer/tools/2026/09/24/plan-mode-is-dead.html) |

**In Claude Code:** Plan mode (`Shift+Tab` or `/plan`) still ships. `/goal <condition>` turns "how to check" into a finish line. **Artifact:** [Lauren Tan's prompts](./artifacts/lauren-tan-prompts.md)

---

## 3. Effort and model choice

Medium effort covers most work. High effort and bigger models are for checking and for hard edge cases.

### Build on low or medium, verify on high

You pay for deep thinking only where it finds bugs.

| Who | What they said | Source |
|---|---|---|
| Thariq Shihipar | "a loop of getting the model to interview me then implementing on low/medium effort, reviewing what it built, and then running verification on high effort." | [X article, Sep 25](https://x.com/trq212/status/2103576349499855160) |
| Kieran Klaassen | "Higher effort goes deeper, not wider." | [X, Sep 22](https://x.com/kieranklaassen/status/2102437874696380671) |
| Matt Pocock | First mistake on his list: "Your effort level is too high" | [X, Oct 13](https://x.com/mattpocockuk/status/2109973273924579720) |

### Raise effort before you switch models

Effort is a cheaper dial than the model.

| Who | What they said | Source |
|---|---|---|
| Anthropic | "Before you move models, try adjusting your effort level." Low first, then high only for failures: about 97% passed at $0.17 a task. All on high: 95.3% at $0.29. | [Guide, Nov 9](https://claude.dev/blog/which-claude-model-should-you-build-with/) |
| Lydia Hallie | "Switching effort mid-session on Opus 5.5 doesn't break your prompt cache" (needs v2.1.280+) | [X, Sep 22](https://x.com/lydiahallie/status/2102513987699212344) |
| Nate Herk | Built the same app at every effort level. The most expensive run wasn't the best. | [Video, Sep 24](https://www.youtube.com/watch?v=QCkHIyEPIYo) |

### One model plans and checks, another writes the code

Judgment stays with the model you trust most. The typing goes to whichever one has capacity.

| Who | What they said | Source |
|---|---|---|
| Peter Steinberger | "Keep specification, judgment, and verification in Claude." | [codex-first skill, Nov](https://github.com/steipete/agent-scripts/blob/main/skills/codex-first/SKILL.md) |
| Matt Van Horn | "Claude Code writes the prompt, Codex does the work, and Claude Code checks it." | [X, Oct 5](https://x.com/mvanhorn/status/2107139054907388097) |

### Use cheap models once the plan is clear

The hard thinking is done, and a compiler or tests catch the small mistakes.

| Who | What they said | Source |
|---|---|---|
| Kieran Klaassen | His plugin can "run fully specified units on cheaper worker models" | [v3.38.0, Nov 11](https://github.com/EveryInc/compound-engineering-plugin/releases) |
| Geoffrey Huntley | "a mix of GPT 6.1 sol on no or low reasoning, and GLM/Kimi," checked by a strict compiler | [Blog, Oct 2](https://ghuntley.com/readable/) |

**In Claude Code:** `/effort low`, `medium`, or `high`. `/effort status` shows the current level. **Artifact:** [The effort loop](./artifacts/thariq-shihipar-effort-loop.md)

---

## 4. Instructions and skills

Each new model makes some instructions useless. People now write fewer of them and rewrite them often.

### Delete instruction files after each model release

Rules written for weaker models now get in the way, and every line costs tokens.

| Who | What they said | Source |
|---|---|---|
| Geoffrey Huntley | `AGENTS.md` and most skills "should be deleted after every model release, or at least every couple of months, and redone." | [Blog, Oct 16](https://ghuntley.com/toronto/) |
| Garry Tan | Removed his `/investigate` skill "because Opus 5.5 does it better without it." | [X, Nov 7](https://x.com/garrytan/status/2118920030243139596) |
| Lydia Hallie (Anthropic) | Talk: Rethinking Claude Code Best Practices | [Video, Nov 11](https://www.youtube.com/watch?v=vlfCjWuv4es) |
| Lance Martin (Anthropic) | Talk: Your Old Prompts Are Making Claude Worse | [Video, Nov 6](https://www.youtube.com/watch?v=ys6YQ2yfBpM) |

### Test skills with evals

You find out whether a skill still helps instead of guessing.

| Who | What they said | Source |
|---|---|---|
| Garry Tan | "Eval-driven development loops for agent skills is necessary." | [X, Nov 7](https://x.com/garrytan/status/2118920030243139596) |
| Garry Tan | A month earlier he "deleted about a thousand lines of markdown from gstack" | [X, Oct 3](https://x.com/garrytan/status/2106298398441951497) |

### Keep skills and their descriptions short

Long instruction files crowd out the actual task.

| Who | What they said | Source |
|---|---|---|
| Matt Pocock | "Your skills are too long" and "You've overloaded your global steering files." | [X, Oct 13](https://x.com/mattpocockuk/status/2109973273924579720) |
| OpenAI | Skill descriptions "should be as short as possible while making it clear when the model should use them" | [Guide, Sep 11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) |

### Share only the rules several people need

The team's shared file stays small.

| Who | What they said | Source |
|---|---|---|
| TeamRetro | Five developers pooled 444 private memory entries. "A rule earns promotion when two or more people wrote it down independently." | [Blog, Sep 23](https://www.teamretro.com/blog/claude-md-for-teams/) |

### Make a skill set a default

The agent does the right thing without being asked each time.

| Who | What they said | Source |
|---|---|---|
| Garry Tan | His `methodology-appendix` skill adds the exact queries and rebuild steps to every data memo, "Appended by default, without asking." | [X, Nov 17](https://x.com/garrytan/status/2122586989082059129) |
| Jesse Vincent | His toolsmith plugin tells the main session to "hand that work off to a toolsmith subagent" | [Blog, Nov 17](https://blog.fsck.com/2026/11/17/toolsmith/) |

**In Claude Code:** it reads both `CLAUDE.md` and `AGENTS.md`. Skills live in `.claude/skills/`. MCP servers can now ship their own skills ([Boris, X, Nov 24](https://x.com/bcherny/status/2125292098165612585)). **Artifact:** [Garry Tan's methodology-appendix skill](./artifacts/garry-tan-methodology-appendix.md)

---

## 5. An agent-friendly codebase

Agents copy what's already in the repo. Fixing the repo improves every future session.

### Fix the environment instead of correcting the agent

A fix in the code lasts. A correction in chat is gone next session.

| Who | What they said | Source |
|---|---|---|
| Lauren Tan | "categorically eliminate problems through code and you won't need to think about it again." | [X, Oct 16](https://x.com/poteto/status/2111133080526495985) |
| Lauren Tan | Her `/correct` skill finds mistakes you keep correcting and "fixes it with architecture, types, and checks." | [X, Oct 4](https://x.com/poteto/status/2106542593656111276) |

### Turn written rules into checks

An agent can skip a rule in `AGENTS.md`. It can't skip a failing build.

| Who | What they said | Source |
|---|---|---|
| Guillermo Rauch | His `gdp-ts` makes the type checker block calls that skip an auth check. Agents "*thrive* in tight loops with hard constraints that would frustrate us." | [X, Oct 5](https://x.com/rauchg/status/2107119811444748555) |
| Dan Vega | Turns `AGENTS.md` rules into tests | [Video, Nov 23](https://www.youtube.com/watch?v=meQlaQiM6jY) |
| Takuya Matsuyama | Grouped code by feature, let lint enforce the borders, and fixed 55 bugs in a week | [Blog, Nov 20](https://www.devas.life/how-i-fixed-55-bugs-in-a-week-by-making-my-monorepo-more-agent-friendly/) |

### Find where agents get lost

Every slow search costs tokens on every future task.

| Who | What they said | Source |
|---|---|---|
| Matt Pocock | His `/retro` prompt reads your last 10 sessions and finds the slow spots. "Improving navigability is such an underrated way to save tokens." | [X, Oct 2](https://x.com/mattpocockuk/status/2105951409887949107) |

### Cap file size and remove comments

Small files are cheap to read. Agents copy the hacks that comments excuse.

| Who | What they said | Source |
|---|---|---|
| Matt Pocock | A pre-commit hook blocks files over 5,000 tokens: "The simplest investment I ever made in my codebase." | [X, Oct 18](https://x.com/mattpocockuk/status/2111708560715292675) |
| Matt Pocock | Sorted every comment, deleted or moved it, and added a lint rule: "I'm sold - comments considered harmful" | [X, Nov 20](https://x.com/mattpocockuk/status/2123798388227403983) |

### Delete old code and useless tests

Agents copy whatever patterns they find, dead ones included.

| Who | What they said | Source |
|---|---|---|
| Peter Steinberger | "Fix/refactor: delete old path by default." | [AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD) |
| Peter Steinberger | OpenClaw "deleted around 400k LOC of its own tests without much change in code coverage." | [X, Sep 24](https://x.com/steipete/status/2103147927313199260) |
| Geoffrey Huntley | Runs cleanup as "a janitorial Roomba task" on a schedule | [X, Oct 16](https://x.com/geoffreyhuntley/status/2111161924683456867) |

**Artifact:** [Pocock's three prompts: /retro, the 5k-token hook, comment cleanup](./artifacts/matt-pocock-prompts.md)

---

## 6. Validation

The agent should prove its work before you look at it. Checks that give the same answer every time beat a model reading code.

### Give the agent a way to check its own work

It finds its own mistakes before you do.

| Who | What they said | Source |
|---|---|---|
| Daniel Lockyer | "I'd say ~75% of my issues with AI coding disappeared once I gave my agent the ability to verify its own work" | [X, Oct 12](https://x.com/DanielLockyer/status/2109726478154015111) |
| Anthropic | Each repo gets a `verify` skill that starts and drives the app | [Blog, Nov 16](https://claude.dev/blog/how-the-claude-code-team-thinks-about-verification/) · [video](https://www.youtube.com/watch?v=mQZB0l-rhxE) |
| Lauren Tan | Her pstack has a `/create-verification-skill` | [X, Oct 12](https://x.com/poteto/status/2109436202554372476) |
| Simon Willison | Gave Claude Code live microphones to track down a mystery beep | [Blog, Nov 9](https://simonwillison.net/2026/Nov/9/mysterious-beeps/) |

### Prefer checks that give the same answer every time

Tests and type checkers don't change their minds. A model reviewer can.

| Who | What they said | Source |
|---|---|---|
| Geoffrey Huntley | "The best way to stop it closing on bad output is deterministic checks. These aren't skills. This is engineering again." | [Blog, Nov 11](https://ghuntley.com/answer/) |
| Geoffrey Huntley | Strict types become "compiler errors that the LLM picks up and fixes automatically, every loop." | [Blog, Oct 2](https://ghuntley.com/readable/) |

### Keep the check out of the agent's reach

Otherwise the agent can pass by weakening the test.

| Who | What they said | Source |
|---|---|---|
| Anthropic | "If a change can modify the check that judges it, the check is broken." If a check still fails after three rounds, Claude stops and calls a person. | [Blog, Nov 16](https://claude.dev/blog/how-the-claude-code-team-thinks-about-verification/) |

### Use formal proofs where bugs hide

A proof covers every possible state, not only the cases you thought to test.

| Who | What they said | Source |
|---|---|---|
| Boris Cherny | Used Opus 5.5 with Lean, a proof language, on the Agent SDK: "A couple short prompts = 16 PRs fixing various bugs and race conditions." | [X, Sep 22](https://x.com/bcherny/status/2102543349102338309) |
| Lauren Tan | Her `/statechart` skill found "2 real bugs" | [X, Oct 29](https://x.com/poteto/status/2115880102601101414) |
| Kent Beck | "Formal Methods Pay Off" (mostly paywalled) | [Newsletter, Sep 17](https://newsletter.kentbeck.com/p/formal-methods-pay-off) |

### Don't measure by test count

Tests that restate the code always pass and catch nothing.

| Who | What they said | Source |
|---|---|---|
| Peter Steinberger | "Modern models just love writing tests for every tiny change, even if they aren't useful." | [X, Sep 24](https://x.com/steipete/status/2103147927313199260) |
| Ray Fernando | "Most of them restate the code they were written after, so they always pass and catch almost nothing." Shares a prompt to delete them. | [X, Sep 24](https://x.com/RayFernando1337/status/2102927565778522610) |

**In Claude Code:** hooks can run your checks on every edit. `/goal` keeps working until a check passes.

---

## 7. Code review

Match review to risk, and don't let models argue in loops.

### Review by risk

People spend their time on the changes that can do damage.

| Who | What they said | Source |
|---|---|---|
| Anthropic | Low-risk changes need no human reviewer, medium needs one, high needs two. "An agent's approval never counts as a person's, either." | [Blog, Oct 15](https://claude.dev/blog/solving-code-review-at-anthropic/) · [talk, Oct 28](https://www.youtube.com/watch?v=AnsXWH2_EBU) |
| Alex Grebenyuk | The agent attaches proof and a risk rating to each PR | [Bring Receipts, Oct 29](https://kean.blog/post/pr-reviews-are-for-humans) |

### Run a review on every change

A second reader catches what the author missed.

| Who | What they said | Source |
|---|---|---|
| Boris Cherny | Claude Code Review "runs on all of my PRs, and catches almost every bug." | [X, Oct 16](https://x.com/bcherny/status/2111158313463525518) |
| Boris Cherny | It's now part of Claude Ship, which also pushes fixes and checks approvals against your team's policy | [X, Nov 23](https://x.com/bcherny/status/2124961485801836573) |
| Peter Steinberger | Uses a different model: "Always prefer Codex for autoreview, independent of environment." | [AGENTS.MD](https://github.com/steipete/agent-scripts/blob/main/AGENTS.MD) |

### Stop review loops

Two models can trade nitpicks forever.

| Who | What they said | Source |
|---|---|---|
| Jesse Vincent | Reviews now "converge rather than work themselves into aggressive review loops" | [Blog, Sep 21](https://blog.fsck.com/2026/09/21/superpowers-6.4/) |
| Kieran Klaassen | "reserve adversarial passes for material risks" | [v3.37.0, Nov 8](https://github.com/EveryInc/compound-engineering-plugin/releases) |
| Lauren Tan | "i now consider adversarial reviews mostly a waste of tokens," because "agents tend to just get lost in the nitpicks and yagnis." | [X, Nov 3](https://x.com/poteto/status/2117437607940681849) |

### Make the PR easy for a person to read

The reviewer sees the decision first and opens the details only if needed.

| Who | What they said | Source |
|---|---|---|
| Simon Willison | Folds the agent's long write-up into a collapsed `<details>` block, with a short summary on top | [Blog, Nov 9](https://simonwillison.net/2026/Nov/9/details-summary/) |
| Matt Pocock | Lists "You're doing too much human review" as a mistake | [X, Nov 18](https://x.com/mattpocockuk/status/2123098316867051991) |

**In Claude Code:** Claude Ship (beta, Team and Enterprise). `/ship` runs a review and fixes on your own PR.

---

## 8. Long-running and parallel work

Long runs work when there's a finish line, a sandbox, and checks. Without them, they burn money.

### Write down what "done" means before you leave

The agent knows when to stop and what to do if it's stuck.

| Who | What they said | Source |
|---|---|---|
| Lauren Tan | Her overnight contract: the goal, "done means…" conditions, a fresh worktree, a decision log, and an escape hatch | [pstack guide ch. 7](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/07-overnight.md) |
| Anthropic | "Write each task as a self-contained ticket that states what's wrong, what done looks like, and how to prove it." | [Blog, Oct 6](https://claude.dev/blog/claude-code-in-the-cloud/) |

### Use a throwaway machine, and take abilities away

A mistake can't reach production or your secrets.

| Who | What they said | Source |
|---|---|---|
| Geoffrey Huntley | "do not run agents with Nix as root on production hosts, and do not connect agents to production databases. Ever." | [Blog, Nov 11](https://ghuntley.com/answer/) |
| Geoffrey Huntley | His git can't force-push: "The best way to stop a model from doing something is to remove its ability to do it." | same post |
| Simon Willison | Keeps the agent outside the sandbox where its code runs, so secrets never reach it | [Blog, Nov 17](https://simonwillison.net/2026/Nov/17/external-sandboxes-for-coding-agents/) |

> ⚠️ Never start an agent in `~/Downloads`. A website can drop a fake `AGENTS.md` or `CLAUDE.md` there without a click. "In our testing, Claude followed through on this about 50% of the time." ([Forever Security, Oct 22](https://forever.security/blog/hijacking-ai-agents-via-downloads-folder))

### Cap how far ahead it can get

Agents open PRs faster than you can review them.

| Who | What they said | Source |
|---|---|---|
| Matt Adams | "The three-PR cap kept the agent from getting further ahead than I could review." | [Blog, Sep 28](https://www.matt-adams.co.uk/ai/security/2026/09/28/agent-github-backlog-overnight.html) |

### Use one agent when one will do

More agents means more cost and more handoffs.

| Who | What they said | Source |
|---|---|---|
| Jesse Vincent | One session ran a plan "about twice as fast and half as expensive" as a subagent per task | [Blog, Sep 21](https://blog.fsck.com/2026/09/21/superpowers-6.4/) |
| Anthropic | From a 1,000-agent run: "Agents tend to give up on hard problems and misjudge their difficulty." | [Blog, Nov 9](https://claude.dev/blog/safely-scaling-multi-agent-teams-with-fable-5-2/) |

### Let a tool juggle the threads

You stop tracking sessions by hand.

| Who | What they said | Source |
|---|---|---|
| Boris Cherny | "I stopped managing sessions. I just send thoughts as they come, Claude splits them into threads, and the project remembers how I work." | [X, Sep 17](https://x.com/bcherny/status/2100669598995816511) |
| Garry Tan | Uses [Capy](https://capy.ai) for "fix waves on outstanding issues/PRs" | [X, Sep 15](https://x.com/garrytan/status/2099964487667454097) |

**What happens without these:** Armin Ronacher ran an unattended "software factory" for 35 hours. "it burned around 1B tokens for a total of around 1200 USD in raw API costs," and "the factory has delivered absolutely nothing of value." ([Sep 7](https://lucumr.pocoo.org/2026/9/7/astra-why/)) For a fuller rule set, see Dex Horthy's talk [12 Rules for a Software Factory That Doesn't Ship Slop](https://www.youtube.com/watch?v=-NFMsM2y0Vk) (Nov 23).

**In Claude Code:** `/goal` + auto mode, `/loop`, worktrees (`claude -w`), Projects, agent view (`claude agents`), cloud sessions, `/schedule`, dynamic workflows. **Artifacts:** [The overnight contract](./artifacts/lauren-tan-overnight-contract.md) · [Huntley's loop guardrails](./artifacts/geoffrey-huntley-loop-guardrails.md)

---

## 9. Where you work

The engine is the same everywhere. What changes is where the work runs and where you steer it from.

### Run many sessions in the desktop app

You can see every session and its changes side by side.

| Who | What they said | Source |
|---|---|---|
| Thariq Shihipar | Claude Code Desktop is "almost like a v2" | [X, Oct 14](https://x.com/trq212/status/2110463962877989276) |
| Boris Cherny | Projects is "where I do a ton of my coding now." | [X, Sep 17](https://x.com/bcherny/status/2100669598995816511) |
| Juan Andrés Núñez | A long-time Vim user who moved over: "Anthropic is putting more care into the desktop app than into the terminal." | [Blog, Nov 21](https://wmedia.es/en/writing/claude-code-desktop-leaving-the-terminal) |

### Steer from your phone, with limits

Quick decisions don't need a desk.

| Who | What they said | Source |
|---|---|---|
| Simon Willison | Started a project "using Claude Code Cloud via my iPhone" | [Blog, Nov 9](https://simonwillison.net/2026/Nov/9/mysterious-beeps/) |
| Connor Adams | "I gave up on mobile in the end, because I was constantly steering agents while out with family." | [Blog, Oct 20](https://connoradams.co.uk/blog/leaving-the-terminal-for-bb/) |

### Use your own harness

A harness is the program that runs the model and its tools. If it's yours, no vendor can change what it does.

| Who | What they said | Source |
|---|---|---|
| Armin Ronacher | Runs his agent work in Pi, an open-source harness | [Blog, Sep 7](https://lucumr.pocoo.org/2026/9/7/astra-why/) |
| Peter Steinberger | "Another reason why you wanna use your own harness and not one where companies change what you can or can't do at will." | [X, Oct 30](https://x.com/steipete/status/2116153238563242385) |
| Garry Tan | Uses three and shares one memory across them: "Claude, Codex and Capy can now share one memory" | [X, Oct 23](https://x.com/garrytan/status/2113666998442024989) |

### Which surface to use

| Situation | Use |
|---|---|
| Needs my local tools, scripting, the [Agent SDK](https://code.claude.com/docs/en/headless), or Code Mode | **CLI** |
| Sensitive code that must stay on my machine | **CLI** or **Remote Control** (both run locally) |
| Should keep running while my laptop is closed | **Cloud session** |
| A repo I haven't cloned | **Cloud session** |
| Start locally, then steer and approve from my phone | **Remote Control** + the mobile app |
| Many independent tasks at once | several cloud sessions, **Projects**, or **agent view** locally |

- **Remote Control** runs the session on your machine. The phone or web is a window into it. Start it with `claude --rc` or `/rc`. ([Docs](https://code.claude.com/docs/en/remote-control))
- **Cloud sessions** run in Anthropic's cloud and keep going after you disconnect. Start one with `claude --cloud "Fix the auth bug in src/auth/login.ts"`, and pull it back with `--teleport`. ([Docs](https://code.claude.com/docs/en/claude-code-on-the-web))

> ⚠️ `--cloud` creates a **cloud** session. `--remote-control` opens a **local** session you can view remotely, and it needs the local `claude` process to keep running.

---

## What you no longer need

Many habits from 2024 and 2025 were workarounds for weaker models. Newer models (Opus 5.5, Fable 5.2, GPT-6 Astra) don't need them, and some now make results worse. To find these lines in your own setup, run `/checkup prompt-audit` in Claude Code. It flags instructions your model no longer needs ([Lydia Hallie, X, Sep 25](https://x.com/lydiahallie/status/2103617988918485226)).

| You used to… | Why you can stop | Who says so |
|---|---|---|
| Write rules in caps: IMPORTANT, CRITICAL, YOU MUST | Models follow a plain sentence now. Shouting makes them overdo the rule. | Claude Code docs: "piling on emphasis mostly makes Claude over-apply the rule." ([Docs](https://code.claude.com/docs/en/best-practices)) · Lance Martin (Anthropic): it "can lead to verbosity and extra tool calls when working with frontier models." ([X, Sep 2](https://x.com/RLanceMartin/status/2095170001175199771)) |
| Add "think step by step" or "think hard" | The model always thinks first. The effort setting decides how much. | Addy Osmani (Anthropic): "Opus 5.5 always thinks before it replies, and it decides how much. You don't need to ask it to think." ([Guide, Sep 22](https://claude.dev/blog/getting-the-most-out-of-opus-5-5/)) · Claude Code docs: "Effort is the control for that." ([Docs](https://code.claude.com/docs/en/best-practices)) |
| Run on high or max effort all the time | Medium handles most work. Save high for checking. See [section 3](#3-effort-and-model-choice). | Thariq Shihipar: "But you don't need this level of effort for every task." ([X, Sep 25](https://x.com/trq212/status/2103576349499855160)) · Adam Wolff (Claude Code): "I mostly run Opus 5.5 on medium." ([X, Oct 29](https://x.com/dmwlff/status/2115614417689944066)) |
| Run `/compact` or clear context early to stay under the limit | Windows are 1M tokens and compaction runs on its own. Clearing between unrelated tasks still helps. | Claude Code docs: "Most current models have a 1M-token window and compaction happens on its own, so running out is rare." ([Docs](https://code.claude.com/docs/en/best-practices)) · Dex Horthy: "compaction is much better now so for certain things you may not need to explicitly clear or externalize context" ([X, Nov 7](https://x.com/dexhorthy/status/2119165267368698188)) |
| Hand work to subagents to save context | Context is rarely the limit now. Subagents still help for parallel work and a fresh review. See [section 8](#8-long-running-and-parallel-work). | Claude Code docs: "Handing the same task to a subagent doesn't make the answer any better." ([Docs](https://code.claude.com/docs/en/best-practices)) · Diane Sarkis (Anthropic): "a single agent with skills frequently outperformed both the one-prompt-for-everything design and the subagent design" ([Article, Oct 22](https://claude.com/resources/articles/building-agents-when-to-fold-subagents-into-your-main-agent-loop)) |
| Feed the task in tiny steps | Models hold long tasks together. Give the whole task and the finish line. | Addy Osmani: "Give the whole task in one message." ([Guide, Sep 22](https://claude.dev/blog/getting-the-most-out-of-opus-5-5/)) · OpenAI: "overly specific guidance can now hinder results where it previously helped." ([Guide, Sep 11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)) |
| Say "double-check", "run the tests", "don't be lazy", "keep going" | Models test and finish on their own. These lines now cause extra work. Give it a check to pass instead. | OpenAI: "Previous models needed encouragement to run tests and check their work. GPT-6 Astra does that on its own, so the same instructions can lead to unnecessary testing." ([Guide, Sep 11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)) · Claude Code docs: such lines "are more likely to cause over-work than fix a stall." ([Docs](https://code.claude.com/docs/en/best-practices)) |
| Map your architecture and files in `CLAUDE.md` | The agent reads the repo itself. Write down only what the code can't tell it. | Claude Code docs: "Claude reads the repo itself. Only write down what isn't in there." ([Docs](https://code.claude.com/docs/en/best-practices)) · OpenAI: "GPT-6 Astra can work out what it needs to read without being pushed to review the whole project before every change." ([Guide, Sep 11](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra)) |
| Write the whole spec yourself | You still need a spec. You don't have to write it alone: let the model interview you. | Claude Code docs: "Ask Claude to interview you instead" ([Docs](https://code.claude.com/docs/en/best-practices)) · Thariq Shihipar: "Give Claude a spec and ask it to interview me about any details I'm missing" ([X, Sep 25](https://x.com/trq212/status/2103576349499855160)) |

One exception: `ultrathink` is back in Claude Code for a single hard turn ([Adam Wolff, X, Oct 29](https://x.com/dmwlff/status/2115614417689944066)). The Claude Code docs page has no date. It mentions Fable 5.2, so it was written this fall. We read it on December 2.

---

## Where they disagree

| Question | One side | Other side |
|---|---|---|
| Should a model review every change? | Boris and steipete review every PR or commit with a model. | Lauren calls adversarial review "mostly a waste of tokens." Jesse and Kieran keep it but calm it down. |
| Do you read the code? | Mitchell wants you able to explain anything customer-facing. Simon reviews every agent PR. | Van Horn: "I still never read the plans." Huntley on readable code: "I no longer think that's the goal." ([Oct 2](https://ghuntley.com/readable/)) |
| Do you need Plan mode? | Van Horn runs `/ce-plan` on every idea. | Thariq, steipete, and Nadeem are moving away from it. Both sides keep plans in files the agent reads. |
| Go wide or go deep? | Boris, Garry, and Van Horn run many threads and agents. | Thariq and Kent say most people should slow down and focus. |

---

## Contributing

Know an approach we're missing, or spotted something out of date? Open a PR. It needs a primary source (the person's own post, talk, or repo) from the **last three months**. See [CONTRIBUTING.md](./CONTRIBUTING.md).

Every quote is verbatim and every summary links to its source. If you're quoted and want an edit, open an issue.

## License

MIT for the curation and structure. Linked content belongs to its authors.
