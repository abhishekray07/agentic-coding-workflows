# Three prompts: Matt Pocock

Source: his "Prompt of the day" posts on X, Oct–Nov 2026. Prompts are verbatim.

## 1. `/retro`: make the repo easier for agents to navigate

Source: [X, Oct 2 2026](https://x.com/mattpocockuk/status/2105951409887949107)

```text
/retro read my last 10 coding agent sessions and find ways to make my repo easier to navigate. Find where agents take too long to find relevant information, or rely on out-of-date docs.
```

> "Improving navigability is such an underrated way to save tokens."

## 2. A pre-commit hook that blocks files over 5,000 tokens

Source: [X, Oct 18 2026](https://x.com/mattpocockuk/status/2111708560715292675). Paste this to your agent; it writes the hook.

```text
Create a pre-commit hook that prevents files over 5,000 tokens. Tokens = bytes/4.

Run only on staged files. Ignore files which are not authored by agents, like lockfiles or codegen.

Provide explicit instructions on how to split files in the error message.
```

> "The simplest investment I ever made in my codebase. So good."

## 3. Sort every code comment, then ban comments

Source: [X, Nov 20 2026](https://x.com/mattpocockuk/status/2123798388227403983). Replace `<my codebase | this section of the code>` with your target.

```text
Take a look at every code comment in <my codebase | this section of the code>.

Categorise each comment as:

- Tautology: simply repeats what is already visible from the code
- Excuse: many comments allow the agent to get away with a hacky implementation, which then gets propagated through the code
- Stale: references code or implementation information that is no longer relevant
- Decision Record: documents an important, non-obvious decision about the code

For each comment, take this action:

- Tautology/Stale: delete the comment
- Excuse: delete the comment and file an issue to fix the hacky implementation
- Decision Record: move it into an ADR

Once this is done:

- Create a lint rule banning comments for <my codebase | this section of the code>
- Take a ratchet approach, assuming not all comments will be deleted this PR
- Create a /delete-comment skill in this repository so we can repeat this process later
- Estimate for me how many lines of code we'll shed by deleting all comments
```

> "I'm sold - comments considered harmful"
