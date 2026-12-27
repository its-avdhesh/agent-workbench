---
name: repo-docs
description: Analyse the current repository and generate or update only the project documents its complexity needs, at Level 1, 2 or 3.
disable-model-invocation: true
argument-hint: "[optional: level 1|2|3, paths to focus on, documents wanted]"
---
Map the repository and decide which documents it needs. Work in chat first.

Requested scope: $ARGUMENTS

This skill works on its own. When repo-intel calls it, reuse the map and tool inventory already produced and do not scan again.

1. Map the project. Use the `workbench:repo-analyst` agent, or read the repository directly if the agent is unavailable. For large repositories, split the analysis by area into parallel subagents, and set `model: "haiku"` on each. If a map already exists from repo-intel, reuse it.
2. Follow ${CLAUDE_PLUGIN_ROOT}/resources/doc-levels.md for the level definitions, candidate documents and quality rules.
3. Choose the level. If the request names one in $ARGUMENTS, use it. Otherwise recommend one from the analysis and give the reason.
4. Show the user the list of documents and folders to create or update, with one line each on why. Include `docs/tools.md` (tool inventory: CLIs, MCP servers, cloud, with installed, signed-in and suggested status) as a candidate. Use the tool inventory from repo-intel or the tools skill if one exists. Wait for approval before writing anything or creating any folder.
5. Never overwrite an existing document wholesale. Show the proposed changes to each existing file, then apply only what is approved.
6. After approval, create the approved folders (`docs/` by default) and write the approved documents. Cite real paths and commands. Mark unknowns as open questions.
7. Report which files and folders were created or written, and what remains unknown.

If blocked or a step fails, stop and report what failed and why. The orchestrator handles escalation (see ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md).
