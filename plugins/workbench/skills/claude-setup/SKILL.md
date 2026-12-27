---
name: claude-setup
description: Set up Claude Code in a project - detect existing configuration, read the repository, and propose a WORKSPACE.md and CLAUDE.md pattern plus skills, agents and settings that fit it.
disable-model-invocation: true
argument-hint: "[optional: project goals or constraints]"
---
Set up Claude Code for the project in the current directory. Propose only. Do not write files until the owner approves.

$ARGUMENTS

Detect existing configuration first. Check for CLAUDE.md, WORKSPACE.md and CLAUDE.example.md at the root and in subfolders, .gitignore, .claude/settings.json, .claude/agents, .claude/skills, .mcp.json and AGENTS.md. Read every instruction file that exists.

Get the repository map.

- If this skill was called from /workbench:repo-intel, reuse the map and tool inventory it passes in. If docs/tools.md exists, read it too. Do not re-scan the repository.
- If run standalone, run the `workbench:repo-analyst` agent first for a read-only map.

Identify the project purpose, build and test commands, key paths and conventions from the files, not from guesses.

Propose this instruction-file pattern:

- WORKSPACE.md (committed): shared rules for everyone in the project. Include the project overview, build and test commands, key paths, conventions, and the standard execution section from ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md.
- CLAUDE.md (git-ignored, personal): the first line is `@WORKSPACE.md`. After that, add only personal rules. Add `/CLAUDE.md` to .gitignore. The leading slash limits it to the repository root.
- CLAUDE.example.md (committed): a starter that new users copy to CLAUDE.md. It contains `@WORKSPACE.md` and a comment that explains what to add.
- Precedence: project rules (WORKSPACE.md and CLAUDE.md) override the user's global ~/.claude/CLAUDE.md. Do not repeat global rules in project files.

If the project already has a committed CLAUDE.md, propose moving its shared content to WORKSPACE.md. Use `git mv CLAUDE.md WORKSPACE.md` to keep history, then create a new personal CLAUDE.md. Show the diff. Never delete user instructions.

Add skills or agents only when the repository clearly needs them, and say why for each.

Preserve existing user instructions. Show any changed text as a diff against the current file.

Never change permissions, hooks, MCP servers or global settings without explicit approval for each one.

Show the full proposal and wait for approval before writing any file.

If blocked or a step fails, stop and report what failed and why. The orchestrator handles escalation (see ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md).
