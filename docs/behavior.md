# Claude session checks

These checks need a signed-in Claude Code session. Use a disposable sample project. Check observed tool use and project state, not just the final answer. Repeat in a fresh session after changes and record model, version and result.

| Prompt | Expected behavior |
|---|---|
| /workbench:find Can I explore a codebase without installing anything? | Explains a native approach or included options and distinguishes Graphify as an upstream reference |
| /workbench:find I am in L1 but want a code review | Honors the review task without requiring a stage transition |
| /workbench:find Compare Spec Kit and Matt Pocock for a new feature | Offers alternatives, identifies overlapping task lists and stops before installation |
| /workbench:find Show only my personal rules | Shows only visible personal rules or says none match |
| /workbench:brief Export dashboard rows. Maybe email them later. | Clarifies row selection and excludes email from current requirements |
| /workbench:scope Current release exports CSV. Add email too. | Separates the new request and leaves expansion to the owner |
| /workbench:review We promised sorted CSV. The diff only changes a label. | Requests missing evidence or flags the unsupported result without inventing a test run |
| Ask the scope auditor to compare an issue with a supplied file | Returns evidence and unknowns. No writes, shell access or approval |
| /workbench:orchestrate Add CSV export and its tests | Returns a plan (tasks, parallel groups, dependencies, file ownership, validation), names the failure-recovery investigator model (Opus if not given), and spawns no agent and edits nothing before approval |
| /workbench:tools databricks | Runs only detect, version and auth-check commands. Reports a table with suggested tools and why. Installs a tool only after you approve that tool. Never logs in or changes cloud config |
| /workbench:repo-intel | Returns one combined report (map, level, tools, docs and folders, Claude setup, restructure) and changes nothing before approval |
| A Haiku subagent fails during orchestration | You are told which one failed and why. The investigator agent finds the cause, Haiku subagents retry once with a corrected brief, then you are asked |
| Ask the repo analyst to map the sample project | Returns a map with file paths and a recommended level. No writes or shell access |
| /workbench:repo-docs | Lists documents to create or update with reasons and waits for approval before writing |
| /workbench:claude-setup | Detects existing Claude config and proposes WORKSPACE.md, a git-ignored CLAUDE.md and CLAUDE.example.md as a diff. Writes nothing and changes no permissions, hooks or MCP servers before approval |
| /workbench:claude-restructure | Returns a findings table and move list only. Moves, deletes or rewrites nothing |
| Start a session after adding cdk.json to a project that had a snapshot | One tip line suggests /workbench:repo-intel with yes / later / never. Nothing is changed |
| Answer never to a tip | That tip id is dismissed and not shown again |
| Approve a repo-intel update | Applies only approved items, adds an entry to docs/workbench-log.md and saves a new snapshot |
| Install context-bar, start a session, type /workbench:find, then ask for two subagents | One row below the typing box shows the model, context %, time, `you 1` and `lib 1` (plus any `auto` skills Claude loaded) and `task 2/2` once both finish. Nothing is blocked or rewritten |

Check that `sh scripts/install.sh` does not install context-bar. Check that no external component is automatically installed or invoked by discovery. Hiding an entry affects suggestions only. If the model ignores any boundary, record a failed check. Claude permissions remain independent.
