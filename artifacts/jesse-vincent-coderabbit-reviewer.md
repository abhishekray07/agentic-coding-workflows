# "Should we hire this reviewer?" roleplay — Jesse Vincent

Source: [How I'm using coding agents in September, 2025](https://blog.fsck.com/2025/10/05/how-im-using-coding-agents-in-september-2025/)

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

Reviewers usually get a "Strong hire" — but it's not unheard of for Claude to say
the reviewer "didn't take the time to understand our project... No hire," and skip
the bad suggestions.
