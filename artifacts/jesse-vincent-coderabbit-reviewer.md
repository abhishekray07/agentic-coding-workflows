# "Should we hire this reviewer?" roleplay — Jesse Vincent

Source: [How I'm using coding agents in September, 2025](https://blog.fsck.com/2025/10/05/how-im-using-coding-agents-in-september-2025/)

> **Historical (Sept 2025).** This is Jesse's manual method from before Superpowers automated it.
> Today the same flow runs as Superpowers skills: `brainstorming`, `writing-plans`,
> `subagent-driven-development`, and `requesting-code-review`. Install: https://github.com/obra/superpowers

Coding agents are credulous: paste in a code review and they'll "fix" everything,
even the wrong suggestions. Jesse prefixes every external review (e.g. CodeRabbit)
with this roleplay so the agent *evaluates* the reviewer instead of blindly obeying.

```text
A reviewer did some analysis of this PR. They're external, so reading the codebase
cold. This is their analysis of the changes and I'd like you to evaluate the
analysis and the reviewer carefully.

1) should we hire this reviewer
2) which of the issues they've flagged should be fixed?
3) are the fixes they propose the correct ones?

Anything we *should* fix, put on your todo list.
Anything we should skip, tell me about now.

---
<paste the review here>
```

In his words: CodeRabbit "reviewers" typically get a 'Strong hire' review, but it's not
unheard of for Claude to report that the reviewer "seems quite technically adept, but
didn't take the time to understand our project and made a number of suggestions that
are wrong. No hire."
