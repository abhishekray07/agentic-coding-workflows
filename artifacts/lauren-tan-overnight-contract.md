# The overnight contract: Lauren Tan (poteto)

Source: [pstack guide, ch. 7: Run work while you sleep](https://github.com/cursor/plugins/blob/main/pstack/docs/guide/07-overnight.md) (last updated Nov 2026)

Lauren's rule before any unattended run: **earn the trust first.** Only leave a loop alone once you've done the task by hand (or watched an agent do it), the agent has the same tools and signals you'd use, every stage can prove its work, and you've turned repeated failures into tools or checks.

Then hand off with a short contract: the goal, a checkable finish condition, permissions, and an escape hatch.

```text
/poteto-mode im going to bed. migrate every caller to the new parser in a fresh worktree off <base>.
done means zero old callers, all parser fixtures pass, old api deleted.
keep a decision log. don't ask me before committing.
/loop until done. if you're truly stuck after a few hours, stop and write up why.
```

What each line buys you (paraphrased from the guide):
- **"im going to bed"**: the agent stops asking and keeps going.
- **"done means…"**: turns the goal into checks every iteration can run.
- **"fresh worktree off `<base>`"**: the run can't collide with anything else you have open.
- **"don't ask me before committing"**: pre-answers the permission it would otherwise block on.
- **The escape hatch**: it stops at a real dead end and writes up why, instead of reinterpreting the goal for eight hours.

In the morning:

```text
/show-me-your-work catch me up on what you did last night
```

A reviewer on a different model reads the decision log and transcript, and the reply ends with an Attention section of what to check first.

**In Claude Code without pstack:** the same shape works with `/goal <finish condition>` in a fresh worktree (`claude -w`), auto mode, and an instruction to append one row per decision to `decisions.tsv`.

> Pitfall from the guide: "a duration is not a finish condition." "Work on this for 4 hours" gives the agent nothing to check.
