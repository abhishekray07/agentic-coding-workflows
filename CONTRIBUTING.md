# Contributing

This is a curated index of **real, publicly documented** Claude Code / agentic-coding
workflows. The value is accuracy and attribution, so the bar is intentionally high.

## Adding a practitioner

Open a PR that adds a section to `README.md`. It must include:

1. **A real practitioner** — someone who builds, ships heavily with, or has named a
   technique for Claude Code / coding agents. Not an anonymous "10 tips" blog.
2. **A primary source** — their own post, talk, podcast, or repo. Secondary coverage
   (e.g. a writeup *about* them) is fine as a supporting link but there must be a
   primary one.
3. **A distilled "signature move"** — one sentence on what makes their workflow distinct.
4. **3–6 concrete bullets** — paraphrased from the source, not invented.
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
