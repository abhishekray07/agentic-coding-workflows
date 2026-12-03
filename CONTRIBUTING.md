# Contributing

This is a curated index of **real, publicly documented** Claude Code / agentic-coding
workflows. The value is accuracy and attribution, so the bar is intentionally high.

## Adding a practitioner

The README is organized by topic. Open a PR that adds the person to **The people** table and adds their ideas as bullets under the topics they fit. It must include:

1. **A real practitioner** — someone who builds, ships heavily with, or has named a
   technique for Claude Code / coding agents. Not an anonymous "10 tips" blog.
2. **A primary source** — their own post, talk, podcast, or repo. Secondary coverage
   (e.g. a writeup *about* them) is fine as a supporting link but there must be a
   primary one. **It must be from the last three months.** Older posts get removed
   at the next update, even famous ones.
3. **A one-line "signature move"** for the people table, and each idea filed under a topic
   (add a new topic only if none fits).
4. **Concrete bullets** — paraphrased from the source, not invented, each with its own dated link.
5. **A verbatim quote** (optional but nice) — clearly marked.

Keep summaries paraphrased (our words); keep quotes exact. If you're featuring
someone, link the canonical source so readers can go deep.

## Adding an artifact

Genuinely copy-pasteable prompts, hooks, scripts, or config go in `/artifacts`, one
file per artifact. Each file must start with a comment/header crediting the source
with a link. Don't paste someone's entire post — just the runnable bit.

## Style

- Be concrete. "Runs 5–10 agents, each in its own git checkout" beats "uses parallelism."
- No hype. This collection earns trust by being accurate and sourced.
- One practitioner per section; alphabetical-by-impact ordering is fine, we'll sort.

## Corrections

If you're featured and want an edit or removal, open an issue — we'll fix it fast.
