# HTML-as-spec prompt — Thariq Shihipar

Source: [The Unreasonable Effectiveness of HTML](https://x.com/trq212/status/2052809885763747935) · [Lenny's Newsletter](https://www.lennysnewsletter.com/p/how-i-ai-html-is-the-new-markdown)

Thariq (formerly on the Claude Code team at Anthropic, now at OpenAI) reaches for
**HTML files instead of Markdown** for plans, specs, PR explainers, and reports. HTML
supports real layout and mockups, so you no longer need the ASCII diagrams Markdown
forces on you, and you open it in a browser.

The trick is just to ask it to **make an HTML file**.

```text
Create an HTML file with a plan. Help me visualize. Include excerpts, mockups,
code, whatever is needed to give me maximum context.
```

Or append something like this to any request (our adaptation, not his wording):

```text
...output the spec as an HTML file I can open in a browser, with mockups and a
visual layout where it helps.
```

Then open the result in a browser instead of squinting at Markdown in the terminal.

Two more of his habits (May 2026):
- **One HTML explainer per PR:** "I attach a HTML code explainer to every PR I make now."
- **Throwaway editors end with an export:** "The trick is always to end with an export: a
  'copy as JSON' or 'copy as prompt' button."
