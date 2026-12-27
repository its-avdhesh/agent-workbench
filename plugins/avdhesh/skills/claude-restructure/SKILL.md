---
name: claude-restructure
description: Review a repository's structure and Claude configuration, find duplicated, outdated or inconsistent instructions and docs, and propose a cleaner layout.
disable-model-invocation: true
argument-hint: "[optional: areas to focus on]"
---
Review the repository layout and Claude configuration. Propose only. Make no changes.

$ARGUMENTS

Analyse the repository first with the `avdhesh:repo-analyst` agent. Work from its map and from the files it points to.

Find unnecessary complexity, structural inconsistencies, and scattered or duplicated docs. Find outdated or contradictory instructions by comparing CLAUDE.md claims to the actual files and commands. Check each command against the real scripts or config.

Recommend a directory and doc organisation. Propose an updated CLAUDE.md that matches the actual repo and includes the standard execution section from ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md.

Output a proposal only. Give a table of findings with columns: issue, evidence path, proposed change, risk. Then list the moves and edits.

Never move, delete or rewrite files until the owner approves each disruptive change.

Flag anything that could break builds, imports or CI, and name the check that would catch it.

If blocked or the problem needs deeper reasoning, stop and report so the orchestrator can consult the advisor model.
