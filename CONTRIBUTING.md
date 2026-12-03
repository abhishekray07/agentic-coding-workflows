# Contributing

This is a curated index of **real, publicly documented** Claude Code / agentic-coding
workflows. The value is accuracy and attribution, so the bar is intentionally high.

## Adding an approach

The README is organized by topic. Each topic lists approaches in this format:

```markdown
**Name of the approach**
- **Who:** the people who use it
- **Why it helps:** one plain sentence, then their own words with a dated link.
```

Add a new person to an existing approach, or add a new approach under the topic it fits (add a new topic only if none fits). Every entry needs:

1. **A real practitioner.** Someone who builds or ships with coding agents. Not an anonymous "10 tips" post.
2. **A primary source.** Their own post, talk, podcast, or repo, **from the last three months**. Older sources get removed at the next update, even famous ones.
3. **A dated link** for every claim, and quotes copied word for word.

## Adding an artifact

Genuinely copy-pasteable prompts, hooks, scripts, or config go in `/artifacts`, one
file per artifact. Each file must start with a comment/header crediting the source
with a link. Don't paste someone's entire post, just the runnable bit.

## Style

- Be concrete. "Runs 5–10 agents, each in its own git checkout" beats "uses parallelism."
- No hype. This collection earns trust by being accurate and sourced.

## Corrections

If you're featured and want an edit or removal, open an issue and we'll fix it fast.
