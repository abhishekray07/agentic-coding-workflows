# `test && commit || reset` (TCR) — Kent Beck

Source: [@KentBeck](https://twitter.com/KentBeck/status/1044590976982032384) ("the ultimate minimal IDE")

Kent Beck's brutally minimal feedback loop — a natural fit for keeping coding agents
honest. Run the tests; **commit if they pass, hard-reset if they fail.** There is no
"save broken work and fix it later." Either the change is green and kept, or it never
happened.

```bash
# The whole idea, one line:
test && commit || reset

# Concretely (adapt the test command to your project):
npm test && git commit -am wip || git reset --hard
```

Wire it to a watcher so it runs on every save:

```bash
# re-run TCR whenever a file changes (using watchexec)
watchexec -- 'npm test && git commit -am wip || git reset --hard'
```

**Why it pairs with agents:** TCR forces *tiny* increments — exactly what you want when
an agent is generating code. A failed test doesn't leave a half-broken tree for the
agent to thrash on; it vanishes, and the agent starts the next attempt from green.
Kent's broader point: augmented coding makes the agent an **"unpredictable genie,"** and
a tight, automatic test loop is the leash.

> ⚠️ `git reset --hard` discards uncommitted work by design. Use on a feature branch,
> and make sure your editor isn't holding unsaved buffers you care about.
