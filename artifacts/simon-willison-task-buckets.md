# Parallel agents by task-risk bucket — Simon Willison

Source: [Embracing the parallel coding agent lifestyle](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/) (Oct 2025)

> As of 2026 Simon frames the core skill as "agentic engineering": confidently instruct, then
> confidently verify. See the README entry. The buckets below are still a useful filter.

Simon's framing for *which* tasks are safe to fire off in parallel. The bottleneck
is your review capacity, so only the low-stakes buckets run unattended; the risky
one you supervise.

| Bucket | What it is | Parallel-safe? |
|--------|-----------|----------------|
| **Research / proof-of-concept** | "Can library X do Y?" Build a throwaway POC. Tell it to check out new dependency repos and read the code. | ✅ Yes — no code you keep |
| **"How does this work again?"** | Ask the agent to trace where signed cookies are set/read, how subprocesses work, what's undocumented. Stash the answer as future context. | ✅ Yes |
| **Small maintenance** | Fix a deprecation warning, clear a lint nit. "Run the test suite and figure out how to fix the warning." | ✅ Yes — very low stakes |
| **Carefully pre-specified work** | Code you'll keep. You already picked the approach and wrote a detailed spec, so review is cheap. | ⚠️ One at a time, supervised |

Operational notes from his setup:
- Multiple terminals, **YOLO mode** (no approvals) only for tasks where malicious
  instructions can't reach the context.
- Run agents in **isolation** — fresh checkout in `/tmp` (he hadn't adopted worktrees at the time) so parallel
  agents don't collide.
- For riskier tasks, use **async cloud agents** (e.g. Codex Cloud) to limit blast radius.
- Recommended companion read: Josh Bleecher Snyder's "send out a scout" — hand the
  agent a hard task just to learn where the sticky bits are, with no intention of
  landing its code.
