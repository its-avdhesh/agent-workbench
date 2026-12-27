# Changelog

## Unreleased

- Added `/avdhesh:repo-intel`: one flow that maps a repository, inventories its CLIs, MCP servers and cloud, plans docs and folders, proposes the Claude setup and a cleaner layout, and applies only what you approve. `/avdhesh:tools` now suggests missing tools with evidence and installs each one only after you approve it, recording the inventory in `docs/tools.md`. `/avdhesh:claude-setup` proposes a shared `WORKSPACE.md`, a personal git-ignored `CLAUDE.md` that imports it, and `CLAUDE.example.md`, reusing the repo-intel results. Replaced advisor mode with failure recovery: a failed Haiku subagent is reported, the new `avdhesh:investigator` agent (Opus by default, Fable optional) finds the cause, and the work is retried once before asking you. The catalog has 2 new included records (57 in total).
- Moved the shared project rules from `CLAUDE.md` to `WORKSPACE.md`. The root `CLAUDE.md` is now personal and git-ignored; copy `CLAUDE.example.md` to start one.
- Added workspace skills to the `avdhesh` plugin: `/avdhesh:orchestrate` (parallel Haiku subagents with a validation step), `/avdhesh:tools` (read-only CLI and MCP discovery; cloud changes only after approval), `/avdhesh:repo-docs` with the read-only `repo-analyst` agent (Level 1, 2 or 3 documentation), `/avdhesh:claude-setup` and `/avdhesh:claude-restructure` (propose before writing). New resources: `orchestration.md`, `tool-discovery.md`, `doc-levels.md`. The catalog has 7 new included records (55 in total). `Library.html` picks them up at the next `python3 toolkit build`.
- Redesigned `Library.html` as "Workspace" (the page name only; the repo, plugin ids, commands and `toolkit` are unchanged). It is still one offline file with the same CSP. Crimson and cream, light and dark follow the system setting, and a header button switches between them and remembers the choice in that browser. Home has a layered Quick start, a "What is what" type guide and five stage cards. Each stage opens its own page grouped by type, with details in a side drawer. Search results are grouped by type, and saved items have their own view. The new Setup Overview is a view-only canvas of the L1–L8 project lifecycle with zoom, fit, minimap and legend, showing where the workspace helps. Views use hash links (`#/library/L3`, `#/search`, `#/saved`, `#/setup`; the old `#how` opens Setup Overview). The Add entry form lists the 11 types the catalog uses. Search ranking and the saved list are unchanged.

- Renamed the project to Avdhesh Workbench. The local marketplace is now `avdhesh-workbench`, so the plugin ids are `avdhesh@avdhesh-workbench` and `context-bar@avdhesh-workbench`. An install made under `avdhesh-toolkit` keeps working until you remove it; run `sh scripts/install.sh` to register the new name. The plugin name `avdhesh`, its `/avdhesh:*` commands and the `toolkit` CLI are unchanged.
- Added the optional context-bar plugin (`plugins/context-bar`) to the local marketplace. It is installed only on request and `toolkit doctor` validates and tests it. It sits below the typing box, on the status line. Its skills section shows auto-loaded, typed and library skills in context. The catalog lists it as `context-bar`, so `/avdhesh:find` and `toolkit find` can suggest it.

## 0.1.0 — Local preview

The first milestone is discovery and user choice. Includes a searchable catalog, personal entries, optional stage hints, a local Claude Code plugin and four optional manual resources. No compulsory workflow, automatic third-party installation or public release.

## Backlog without assigned versions

- Compare provider compatibility and record tested upstream versions.
- Support more than one personal preference profile.
- Consider optional provider adapters after a demonstrated need.

Select one improvement after testing the preview. No backlog item is committed to the next version.
