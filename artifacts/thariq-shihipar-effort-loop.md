# The effort loop: Thariq Shihipar

Source: ["Using Claude Code: Spending your effort", X article, Sep 25 2026](https://x.com/trq212/status/2103576349499855160)

> "I'm now running a loop of getting the model to interview me then implementing on low/medium effort, reviewing what it built, and then running verification on high effort."

## In Claude Code

Our step-by-step version of his loop (the commands are ours; the levels are his):

1. **Interview.** Ask Claude to interview you about the task until it understands the goal and the edge cases.
2. **Build on low or medium.** `/effort medium` (his default: "Medium: for most of my regular software engineering work, e.g. new feature implementation."), or `/effort low` for small, well-understood changes.
3. **Review** what it built yourself.
4. **Verify on high.** `/effort high`, then ask Claude to check the work against the goal. In his words, "higher effort is best for tasks with lots of hidden edge cases."

`/effort status` shows the current level.
