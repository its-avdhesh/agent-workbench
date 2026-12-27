---
name: repo-intel
description: "Understand a repository end to end: map it, inventory its tools, plan its docs and Claude setup, and propose a cleaner layout."
disable-model-invocation: true
argument-hint: "[optional: level 1|2|3, focus areas]"
---
Run one repository intelligence pass. Each step reuses the output of the step before it. Work in chat first. Change nothing until the user approves. A workbench tip can also start this pass when the project changes (see `hooks/evolve-check.sh`).

Requested scope: $ARGUMENTS

1. Map the repository. Run the `workbench:repo-analyst` agent (read-only). For large repositories, split the work by area into parallel subagents, and set `model: "haiku"` on each. Keep the map. Later steps reuse it and do not scan again.

2. Choose the documentation level. Follow ${CLAUDE_PLUGIN_ROOT}/resources/doc-levels.md. Levels are tiers, not steps, so the run can start at Level 2 or 3. If $ARGUMENTS names a level, use it. Otherwise recommend one from the map and give the reason.

3. Inventory tools. Follow ${CLAUDE_PLUGIN_ROOT}/skills/tools/SKILL.md and ${CLAUDE_PLUGIN_ROOT}/resources/tool-discovery.md. Start from the tool signals in the map. Detect the CLIs, MCP servers and cloud the project uses. Check whether each one is installed and signed in, using read-only commands only. Suggest missing tools with the reason, for example "databricks.yml found, so suggest Databricks CLI". Install nothing unless the user approves that specific tool.

4. Plan docs and folders. Follow ${CLAUDE_PLUGIN_ROOT}/skills/repo-docs/SKILL.md. Propose the documents and folders the project needs, with `docs/` as the default folder. Include `docs/tools.md` for the tool inventory from step 3. Use the map from step 1.

5. Plan the Claude setup. Follow ${CLAUDE_PLUGIN_ROOT}/skills/claude-setup/SKILL.md. Pass it the map and the tool inventory so it does not re-scan. Propose only.

6. Plan the restructure. Follow ${CLAUDE_PLUGIN_ROOT}/skills/claude-restructure/SKILL.md. Propose only. Make no moves or deletes.

Then show ONE combined report with these sections, in this order:

- Map
- Level and why
- Tools (table: tool, needed because, installed, signed in, suggestion)
- Docs and folders to create
- Claude setup proposal
- Restructure proposal

Mark the recommended option in each section with "(Recommended)" and give a one-line reason.

Wait for the user's approval. Apply only the approved items. Create folders and write docs only after approval. Never move or delete a file without a separate approval for that change.

After applying the approved items, log them. Create `docs/workbench-log.md` in the user's project if it is missing, with the title `# Workbench log`. Add the new entry at the top, under the title (newest first). Use this format:

## YYYY-MM-DD: <short title>
- Trigger: <what started it, e.g. tip "started using AWS (found cdk.json)" or user request>
- Changed: <files and tools changed>
- Why it helps: <one or two lines>

Then run `sh "${CLAUDE_PLUGIN_ROOT}/hooks/evolve-check.sh" snapshot` so the same tip does not repeat.

If blocked or a step fails, stop and report what failed and why. The orchestrator handles escalation (see ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md).
