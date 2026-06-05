# Planning prompt — Jesse Vincent

Source: [How I'm using coding agents in September, 2025](https://blog.fsck.com/2025/10/05/how-im-using-coding-agents-in-september-2025/)

Run this *after* the brainstorm, to produce a plan so detailed that a fresh
"implementer" session can execute it without hand-holding. The "zero context /
questionable taste" framing forces the agent to write down everything.

```text
Great. I need your help to write out a comprehensive implementation plan.

Assume that the engineer has zero context for our codebase and questionable taste.
Document everything they need to know: which files to touch for each task, code,
testing, docs they might need to check, how to test it. Give them the whole plan
as bite-sized tasks. DRY. YAGNI. TDD. frequent commits.

Assume they are a skilled developer, but know almost nothing about our toolset or
problem domain. Assume they don't know good test design very well.

Please write out this plan, in full detail, into docs/plans/
```

**Then run two sessions** (the core of Jesse's method):
- **Implementer** (new tab, same dir): `Please read docs/plans/<plan>.md and <design doc>. Execute the first 3-4 tasks. If you have questions, please stop and ask me. DO NOT DEVIATE FROM THE PLAN.`
- **Architect** (the planning session): `The implementer says it's done tasks 1-3. Please check the work carefully.`

You play PM, copy/pasting reviews between them. Between chunks, **`/clear` the
implementer (not `/compact`)** and tell it to start at the next task.
