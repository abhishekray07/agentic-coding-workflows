# Loop guardrails: Geoffrey Huntley

Sources: [the answer to ai is engineering, Nov 11 2026](https://ghuntley.com/answer/) · [software doesn't need to be readable anymore, Oct 2 2026](https://ghuntley.com/readable/) · [state of agentic coding #11, Oct 16 2026](https://ghuntley.com/toronto/)

Huntley still runs agents in loops ("When I run my loops, I give my agents sudo."). The simplest form is a shell loop that feeds the same prompt to the agent again and again:

```bash
# Run ONLY inside a throwaway machine or container. It loops forever and edits files.
while :; do
  cat PROMPT.md | claude -p
done
```

`/goal <finish condition>` with auto mode is the built-in Claude Code version.

## His current rules (paraphrased, with his words quoted)

1. **Full power, throwaway machine.** Loops get root, but "do not run agents with Nix as root on production hosts, and do not connect agents to production databases. Ever."
2. **Remove the ability, don't ask nicely.** He runs a patched git that can't force-push. "The best way to stop a model from doing something is to remove its ability to do it."
3. **Deterministic checks, not prompt tricks.** Pre-commit hooks, static analysis, property-based tests. "These aren't skills. This is engineering again."
4. **Strict types give back pressure.** "compiler errors that the LLM picks up and fixes automatically, every loop." That lets him use cheaper models.
5. **Treat AGENTS.md as disposable.** It and most skills "should be deleted after every model release, or at least every couple of months, and redone."
