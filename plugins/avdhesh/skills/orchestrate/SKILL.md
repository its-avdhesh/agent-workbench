---
name: orchestrate
description: Plan a substantial task as parallel subagent work with Haiku workers, Opus advisor escalation and a final validation step.
disable-model-invocation: true
argument-hint: "[task description] [advisor: opus|fable]"
---
Read the task below as input.

$ARGUMENTS

Follow ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md.

If the scope is unclear, ask clarifying questions before planning. If the advisor model is not given, ask which to use (default Opus).

Output an execution plan with:

- The list of tasks.
- Which tasks run in parallel.
- Which tasks are split further, and into what.
- Dependencies and order.
- Agent count.
- File ownership per agent.
- Validation steps.

Wait for the user's approval before spawning any agent or editing any file.

Never change settings, permissions or hooks.
