# Agent Workbench workspace rules

Shared rules for everyone working in this repository. Pull them into your own `CLAUDE.md` with the line `@WORKSPACE.md` (see `CLAUDE.example.md`). These project rules override your global `~/.claude/CLAUDE.md` where they differ.

## Maintaining the workbench

This repository helps people choose capabilities for a task. Preserve user choice. A stage is a hint, never a required sequence. Keep discovery separate from execution and upstream references distinct from included files.

- Keep changes limited to the requested outcome. Record extra ideas separately.
- Never install upstream providers, add global hooks, change permissions, publish or tag as a side effect of catalog work.
- Preserve personal.json and third-party ownership. Do not commit personal data or generated private exports.
- Edit web/index.html to change the browser. Regenerate with python3 toolkit build.
- Run python3 toolkit check and python3 -m unittest discover -s tests -v. If Claude Code is available also run python3 toolkit doctor.
- For behavior changes use docs/behavior.md. Report only checks actually performed.

## How to answer

- Keep answers small, simple, precise, and concise.
- Be technical, but use plain words.
- Put a blank line between points or sections so answers are easy to scan.
- When suggesting, planning, or asking for approval, always include a recommendation.
  - Mark it clearly, e.g. "(Recommended)".
  - Give a one-line reason for it.

## How to work on tasks

For small lookups and quick questions, just answer. For any real task:

1. Ask follow-up questions until the goal and scope are clear.
2. Show a short plan.
3. Wait for explicit approval before changing anything.
4. After approval, follow the orchestration rules below.

## Agent orchestration

Decompose every substantial task and delegate it to parallel subagents where possible.

- Default subagent model: Haiku. Your own `CLAUDE.md` can set a different model.
- Failure recovery: if a subagent fails, tell the user which one and why, run the `workbench:investigator` agent on a stronger model (Opus by default, Fable optional) to find the cause, then re-run Haiku subagents with the corrected brief. If the retry fails, ask the user.
- Allocate agents by size and complexity, not by the number of top-level tasks. Split a complex task into smaller independent subtasks with their own agents.
- Work out which tasks are independent, which can run at the same time, which need splitting, and which depend on others and must run in order.
- Send independent subagents in one message so they run in parallel.
- Give each subagent a clear responsibility and deliverable.
- Avoid unnecessary agents, conflicting edits to the same files and duplicated work.

The primary agent acts as the orchestrator: understand the full requirement, plan, decompose, assign, monitor and handle failures, resolve conflicts, and validate the combined result before reporting completion.
