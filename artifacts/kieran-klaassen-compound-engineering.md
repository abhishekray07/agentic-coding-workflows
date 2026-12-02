# Compound engineering — Kieran Klaassen (Every)

Source: [Every — Compound Engineering guide](https://every.to/guides/compound-engineering) · [Compound Engineering Gets an Upgrade (May 2026, updated Nov 2026)](https://every.to/p/compound-engineering-gets-an-upgrade) · plugin: [`EveryInc/compound-engineering-plugin`](https://github.com/EveryInc/compound-engineering-plugin)

**Core philosophy:** each unit of engineering work should make subsequent units
*easier — not harder*. Features teach the system new capabilities; bug fixes
eliminate categories of future bugs; patterns get codified into tools.

## The loop

```
ideate → brainstorm → plan → work → review → polish → compound → repeat
```

- **Human bookends, agent middle.** You decide what's worth building (ideate/brainstorm)
  and judge the result (polish/compound). The agent plans, codes, tests, reviews, and
  preps the PR.
- **Compound is the step everyone skips — and it's where the gains are.** After shipping,
  capture the reusable insight. The plugin's `/ce-compound` writes it to `docs/solutions/`,
  which the next `/ce-plan` reads as grounding (project-wide rules still go in `CLAUDE.md` /
  `AGENTS.md`). Verify: *"Would the system catch this automatically next time?"*

## The commands (plugin v3.40, Nov 2026)

`/ce-plan` → `/ce-work` → review → `/ce-polish` (opens the running app; you say what feels
off) → `/ce-compound`. `/lfg` runs the whole loop. The plugin is now 38 skills, with
reviewer agents living inside them.

## Principles worth stealing

- **Plans are the new code.** The plan doc is the most important artifact you produce.
- **50/50 rule.** Half your time on features, half on improving the *system* (review
  agents, test generators, docs). "An hour spent creating a review agent saves 10 hours
  of review over the next year."
- **Taste belongs in systems, not in review.** Bake judgment into `CLAUDE.md`, custom
  agents, and slash commands instead of re-checking every diff by hand.
- **Make the environment agent-native.** If a human can run tests / read logs / take
  screenshots / open PRs, the agent should be able to too.

## When you have no tooling, ask the agent these 3 questions before approving

1. "What was the hardest decision you made here?"
2. "What alternatives did you reject, and why?"
3. "What are you least confident about?"

## Install the plugin

**Claude Code:**
```
/plugin marketplace add EveryInc/compound-engineering-plugin
/plugin install compound-engineering
```

**Cursor:** `/add-plugin compound-engineering` (or search "compound engineering" in the marketplace).

Full Codex / Copilot / Gemini instructions: see the [plugin repo](https://github.com/EveryInc/compound-engineering-plugin).
