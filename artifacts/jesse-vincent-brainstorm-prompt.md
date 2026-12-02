# Brainstorm prompt — Jesse Vincent

Source: [How I'm using coding agents in September, 2025](https://blog.fsck.com/2025/10/05/how-im-using-coding-agents-in-september-2025/)

> **Historical (Sept 2025).** This is Jesse's manual method from before Superpowers automated it.
> Today the same flow runs as Superpowers skills: `brainstorming`, `writing-plans`,
> `subagent-driven-development`, and `requesting-code-review`. Install: https://github.com/obra/superpowers

The first step of Jesse's pipeline. Paste this to turn a rough idea into a design
doc — the "one question at a time" + "200–300 word chunks" constraints keep you
actually engaged instead of skimming a wall of text.

```text
I've got an idea I want to talk through with you. I'd like you to help me turn it
into a fully formed design and spec (and eventually an implementation plan)

Check out the current state of the project in our working directory to understand
where we're starting off, then ask me questions, one at a time, to help refine the
idea.

Ideally, the questions would be multiple choice, but open-ended questions are OK,
too. Don't forget: only one question per message.

Once you believe you understand what we're doing, stop and describe the design to
me, in sections of maybe 200-300 words at a time, asking after each section whether
it looks right so far.
```

Claude writes the resulting design into `docs/plans/`. If it tries to jump
straight to code, hit ESC a couple times and rewind.
