---
name: tools
description: Detect which CLIs and MCP servers a project needs, whether they are installed and signed in, and what is missing.
disable-model-invocation: true
argument-hint: "[platform or task, e.g. databricks, azure, frontend]"
---
Check the tools this work needs: $ARGUMENTS

Read the project for signals (config files, pipelines, package manifests) and follow ${CLAUDE_PLUGIN_ROOT}/resources/tool-discovery.md. Include any platform named in the arguments even if no signal file exists.

Run only the read-only detect, version and auth-check commands. Never install, log in, change config or create cloud resources. If something is missing or not signed in, ask the user and suggest they run the interactive command themselves with `! <command>`.

For frontend work, check for a design tool (the Figma MCP server) and recommend design-first: design approval before frontend code changes.

Report one table with these columns: tool, needed because, installed, signed in, next step.

If blocked, or the problem needs deeper reasoning, stop and report so the orchestrator can consult the advisor model.
