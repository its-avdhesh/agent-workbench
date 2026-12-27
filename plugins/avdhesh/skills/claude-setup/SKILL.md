---
name: claude-setup
description: Set up Claude Code in a project - detect existing configuration, read the repository, and propose CLAUDE.md, skills, agents and settings that fit it.
disable-model-invocation: true
argument-hint: "[optional: project goals or constraints]"
---
Set up Claude Code for the project in the current directory. Propose only. Do not write files until the owner approves.

$ARGUMENTS

Detect existing configuration first. Check for CLAUDE.md at the root and in subfolders, .claude/settings.json, .claude/agents, .claude/skills, .mcp.json and AGENTS.md. Read every instruction file that exists.

Understand the repository before proposing anything. Use the `avdhesh:repo-analyst` agent for a read-only map. Identify the project purpose, build and test commands, key paths and conventions from the files, not from guesses.

Propose a CLAUDE.md with these parts: project overview, commands to build and test, key paths, conventions, and the standard execution section from ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md. Add skills or agents only when the repository clearly needs them, and say why for each.

Preserve existing user instructions. Show any changed text as a diff against the current file.

Never change permissions, hooks, MCP servers or global settings without explicit approval for each one.

Show the full proposal and wait for approval before writing any file.

If blocked or the problem needs deeper reasoning, stop and report so the orchestrator can consult the advisor model.
