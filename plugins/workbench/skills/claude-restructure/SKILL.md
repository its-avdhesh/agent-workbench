---
name: claude-restructure
description: Review a repository's structure and Claude configuration, find duplicated, outdated or inconsistent instructions and docs, and propose a cleaner layout with a WORKSPACE.md and CLAUDE.md pattern.
disable-model-invocation: true
argument-hint: "[optional: areas to focus on]"
---
Review the repository layout and Claude configuration. Propose only. Make no changes.

$ARGUMENTS

Get the repository map first.

- If this skill was called from /workbench:repo-intel, reuse the map and tool inventory it passes in. If docs/tools.md exists, read it too. Do not re-scan the repository.
- If run standalone, analyse the repository with the `workbench:repo-analyst` agent first. Work from its map and from the files it points to.

Find unnecessary complexity, structural inconsistencies, and scattered or duplicated docs. Find outdated or contradictory instructions by comparing WORKSPACE.md and CLAUDE.md claims to the actual files and commands. Check each command against the real scripts or config.

Check for rules that repeat across three places:

- WORKSPACE.md (committed, shared by the project)
- CLAUDE.md (git-ignored, personal)
- the user's global ~/.claude/CLAUDE.md

Propose removing each repeat. Remove a copy from CLAUDE.md or WORKSPACE.md when the same rule already sits in the other project file or in the global file. Project rules override global rules, so keep the global copy as the single source for personal defaults.

If the repo lacks the WORKSPACE.md pattern, propose it. Shared rules go in WORKSPACE.md. Personal rules go in a git-ignored CLAUDE.md that starts with `@WORKSPACE.md`. A committed CLAUDE.example.md gives new users a starter. Add `/CLAUDE.md` to .gitignore. If CLAUDE.md is committed, propose `git mv CLAUDE.md WORKSPACE.md` to keep history. See claude-setup for the full pattern.

Recommend a directory and doc organisation. Propose an updated WORKSPACE.md (or CLAUDE.md, if the repo has no pattern yet) that matches the actual repo and includes the standard execution section from ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md.

Output a proposal only. Give a table of findings with columns: issue, evidence path, proposed change, risk. Then list the moves and edits.

Never move, delete or rewrite files until the owner approves each disruptive change.

Flag anything that could break builds, imports or CI, and name the check that would catch it.

If blocked or a step fails, stop and report what failed and why. The orchestrator handles escalation (see ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md).
