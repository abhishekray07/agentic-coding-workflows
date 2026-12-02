# The `/commit-push-pr` slash-command pattern — Boris Cherny

Source: [InfoQ — Inside the Workflow of Claude Code's Creator](https://www.infoq.com/news/2026/01/claude-code-creator-workflow/) (as of Jan 2026)

Boris uses a `/commit-push-pr` command "dozens of times every day." The trick:
**pre-compute git state with inline bash** so the model doesn't waste a round-trip
figuring out what changed — it just acts.

Boris hasn't published the file itself. Below is **our example** of the pattern InfoQ describes, not his exact command.

Create `.claude/commands/commit-push-pr.md`:

```markdown
---
description: Commit all changes, push, and open a PR
---

Current branch: !`git branch --show-current`
Status: !`git status --short`
Diff stat: !`git diff --stat HEAD`
Recent commits: !`git log --oneline -10`

Using the context above:
1. Stage all changes.
2. Write a concise, conventional commit message describing the change.
3. Commit, push to the current branch (set upstream if needed).
4. Open a pull request with a clear title and a short body summarizing what
   changed and why. Include a test plan.
```

Lines beginning with `` !`...` `` run as bash and inline their output when the
command fires, so the model starts with the facts already in context.

> Related: Boris keeps **all** daily workflows (commit, PR, simplify, verify) as
> slash commands in `.claude/commands/` to "reduce the need for explicit prompting."
