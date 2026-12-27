---
name: tools
description: Inventory a project's CLIs, MCP servers and cloud tools, suggest missing ones, and install only after per-tool user approval.
disable-model-invocation: true
argument-hint: "[platform or task, e.g. databricks, azure, frontend]"
---
Check the tools this work needs: $ARGUMENTS

This runs standalone, or as the tool step of /workbench:repo-intel. If repo-intel passes a repo map, use it and skip re-scanning the project.

Follow ${CLAUDE_PLUGIN_ROOT}/resources/tool-discovery.md.

1. Inventory: read the project signals, then list the CLIs, MCP servers and cloud providers the project uses. Include any platform named in the arguments even if no signal file exists. Check installed and signed in with read-only commands only.
2. Suggest: for each tool the project needs but does not have, give a suggestion with its evidence, for example "databricks.yml found, so suggest the Databricks CLI". Suggest an MCP server only if a known one exists. Otherwise say none.
3. Approve: show the suggestion list and ask the user to approve each tool one by one. Never install in bulk.
4. Install: only after explicit approval for that tool, run its install hint. Logins stay interactive. Suggest the user runs `! <command>` themselves.
5. Record: after approval, write or update `docs/tools.md` in the user's project, as set out in the resource file.

Rules:

- Discovery is read-only. Never install, log in, change config or create cloud resources during inventory.
- Cloud work keeps the procedure in the resource file: inspect, propose with cost and risk, approve, apply, validate.

For frontend work, check the Figma MCP server is listed and recommend design-first: design approval before frontend code changes.

Report one table with these columns: tool, type, needed because, installed, signed in, status.

If blocked or a step fails, stop and report what failed and why. The orchestrator handles escalation (see ${CLAUDE_PLUGIN_ROOT}/resources/orchestration.md).
