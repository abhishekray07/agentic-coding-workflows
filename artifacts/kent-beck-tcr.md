# `test && commit || reset` (TCR) — Kent Beck

Source: [@KentBeck, Sep 2018](https://twitter.com/KentBeck/status/1044590976982032384). Kent credits "our Code Camp" with
inventing it; he popularized it.

A brutally minimal feedback loop — a natural fit for keeping coding agents
honest. Run the tests; **commit if they pass, hard-reset if they fail.** There is no
"save broken work and fix it later." Either the change is green and kept, or it never
happened.

```bash
# The whole idea, one line:
test && commit || reset

# Concretely (adapt the test command to your project). Reset only when the
# TESTS fail, so a failed commit can't wipe good work:
if npm test; then git add -A && git commit -m wip; else git reset --hard; fi
```

Wire it to a watcher so it runs on every save:

```bash
# re-run TCR whenever a file changes (using watchexec)
watchexec -- 'if npm test; then git add -A && git commit -m wip; else git reset --hard; fi'
```

**Why it pairs with agents:** TCR forces *tiny* increments — exactly what you want when
an agent is generating code. A failed test doesn't leave a half-broken tree for the
agent to thrash on; it vanishes, and the agent starts the next attempt from green.
Kent's broader point: augmented coding makes the agent a **"genie"** that can go off track, and
a tight, automatic test loop is the leash. In 2026 he puts it as trust: "AI wants big
batches, trust wants small verified steps" ([Oct 2026](https://newsletter.kentbeck.com/p/trust-is-the-binding-constraint)).

> ⚠️ `git reset --hard` discards uncommitted changes to tracked files by design. It does
> **not** remove new untracked files, so a failed attempt can leave those behind (add
> `git clean -fd` only if you understand it deletes them). Use on a feature branch, and
> make sure your editor isn't holding unsaved buffers you care about.
