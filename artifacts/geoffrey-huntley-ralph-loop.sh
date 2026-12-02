#!/usr/bin/env bash
# The "Ralph" technique — Geoffrey Huntley
# https://ghuntley.com/ralph/
#
# In its purest form, Ralph is a Bash loop that feeds the same prompt to a
# coding agent over and over. Each iteration does ONE task, then loops back.
# You tune behavior by editing PROMPT.md (adding "signs"), not by blaming the tool.
#
# Works with any agent that doesn't cap tool calls (Claude Code, Amp, Codex, ...).
#
# 2026 update: Huntley now frames this as "loop engineering": put the whole system
# under test so feedback steers the loop (https://ghuntley.com/agency/).
# Native Claude Code equivalent: /goal <finish condition> with auto mode.

# Huntley's original line (from the post):
#   while :; do cat PROMPT.md | claude-code ; done
#
# The installed CLI today is `claude`, and -p runs one prompt non-interactively.
# Run this in a sandbox or throwaway checkout: it loops forever and edits files.
while :; do
  cat PROMPT.md | claude -p
done

# ---------------------------------------------------------------------------
# PROMPT.md principles (paraphrased from the post — tune to your project):
#
#   1. ONE thing per loop. Trust the model to choose the most important next item.
#   2. Keep a fix_plan.md TODO. Study it first; keep it updated; delete it often.
#   3. Specs live in files (specs/*), written up-front via a long conversation.
#   4. Use subagents as a SCHEDULER: parallel subagents for search/writes,
#      but only ONE subagent for build/test (avoids backpressure).
#   5. "Don't assume not implemented" — search the codebase first (ripgrep is
#      non-deterministic). Think hard.
#   6. After implementing, run the tests for THAT unit of code.
#   7. NO placeholder/stub implementations. Full implementations only.
#   8. When you learn the right build/run command, update AGENT.md (briefly).
#   9. On green: commit, push, and tag (start at 0.0.0, bump patch).
#
# When the codebase breaks badly and the agent can't recover, the fastest fix
# is often `git reset --hard` and re-running the loop. Believe in eventual
# consistency. Ralph is for greenfield; expect ~90% and finish the last mile yourself.
