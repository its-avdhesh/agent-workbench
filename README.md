# Avdhesh Workbench

**v0.1.0, private preview.** An offline library for finding Claude Code capabilities (skills, agents, plugins, tools, templates and references) for a task, then choosing what to use.

![Library home page](docs/images/workspace-home.png)

*The offline `Library.html` home page (generated from `web/index.html`).*

## Contents

- [What it is](#what-it-is)
- [Library index](#library-index)
- [Architecture](#architecture)
- [The library page](#the-library-page)
- [Components](#components)
- [How to use it](#how-to-use-it)
- [Adding your own entries](#adding-your-own-entries)
- [Self-evolving tips](#self-evolving-tips)
- [Development](#development)
- [Privacy and status](#privacy-and-status)

## What it is

The workbench helps you answer questions such as:

- What can I use to understand this unfamiliar repository?
- Which of my tools can review a release without changing files?

It recommends options and compares their limits. It **installs nothing and runs nothing**. Browsing and searching never change your setup.

The levels L1 to L8 describe where a capability is often useful. They are hints, not a required sequence. Any component can be used at any stage.

## Library index

Generated from the catalog by `python3 toolkit build`. Do not edit between the markers.

<!-- library-index:start -->
<details open><summary><strong>Workspace native</strong> (19 included)</summary>

| Name | Type | Use | What it does |
| --- | --- | --- | --- |
| Failure investigator | agent | `agents/investigator.md` | When a Haiku subagent fails, find the root cause on a stronger model and return a corrected brief for the retry. |
| Repository analyst | agent | `agents/repo-analyst.md` | Get a read-only map of an existing repository and a recommended documentation level. |
| Scope auditor | agent | `agents/scope-auditor.md` | Get a second read-only assessment of whether project files support a release claim. |
| Project instructions | instruction | `resources/project-instructions.md` | Draft a project-specific CLAUDE.md with tested commands and conventions. |
| Context bar | plugin | `../context-bar/README.md` | Show a coloured row below the typing box with the model, context window usage, time, skills in context and subagent task progress. |
| Orchestration standard | rule | `resources/orchestration.md` | Standard execution rules for a project WORKSPACE.md: decompose, parallelise, recover from failures, validate. |
| Scope boundaries | rule | `resources/scope-rule.md` | Keep unrelated work outside the active change and flag permission increases. |
| Claude repository restructuring | skill | `/avdhesh:claude-restructure` | Find duplicated, outdated or inconsistent instructions and docs and propose a cleaner structure. |
| Claude workspace setup | skill | `/avdhesh:claude-setup` | Set up Claude Code in a project: shared WORKSPACE.md, personal git-ignored CLAUDE.md and CLAUDE.example.md, using repository intelligence. |
| Evidence review | skill | `/avdhesh:review` | Compare a change against its acceptance criteria and identify untested behavior. |
| Library search | skill | `/avdhesh:find` | Find and compare options from the library in Claude Code. |
| Parallel orchestration | skill | `/avdhesh:orchestrate` | Plan substantial work as parallel Haiku subagents, with automatic failure recovery and a validation step. |
| Release scope | skill | `/avdhesh:scope` | Separate required work from later ideas and suggest a version change. |
| Repository documentation | skill | `/avdhesh:repo-docs` | Generate or update only the project documents a repository needs, at Level 1, 2 or 3. |
| Repository intelligence | skill | `/avdhesh:repo-intel` | Understand a repository end to end: map it, inventory its tools, plan its docs and Claude setup, and propose a cleaner layout. |
| Requirements brief | skill | `/avdhesh:brief` | Turn an idea into a short brief with exclusions and observable acceptance checks. |
| Tool and MCP discovery | skill | `/avdhesh:tools` | Inventory a project's CLIs, MCP servers and cloud, check install and sign-in, and suggest missing tools. |
| Release brief template | template | `resources/release-brief.md` | Capture one release goal with checks, exclusions and rollback notes. |
| Small change workflow | workflow | `resources/change-workflow.md` | Take one change from a failing example to a verified diff and handoff. |

</details>

<details><summary><strong>Upstream references</strong> (38 links)</summary>

| Name | Type | What it does | Link |
| --- | --- | --- | --- |
| Context7 | mcp | Look up library documentation and API examples for a selected version. | [https://github.com/upstash/context7](https://github.com/upstash/context7) |
| GitHub MCP Server | mcp | Read repository files, issues and pull requests through GitHub tools. | [https://github.com/github/github-mcp-server](https://github.com/github/github-mcp-server) |
| Playwright MCP | mcp | Inspect and exercise browser flows through a browser automation server. | [https://github.com/microsoft/playwright-mcp](https://github.com/microsoft/playwright-mcp) |
| Claude-Mem | memory | Recover working context across sessions with persistent memory. | [https://github.com/thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) |
| TencentDB Agent Memory | memory | Team-level memory hub that turns conversations, docs and code into reusable memory for AI agents. | [https://github.com/TencentCloud/TencentDB-Agent-Memory](https://github.com/TencentCloud/TencentDB-Agent-Memory) |
| agentmemory | memory | Local-first persistent memory for AI coding agents, installable as a Claude Code plugin. | [https://github.com/rohitg00/agentmemory](https://github.com/rohitg00/agentmemory) |
| Code Review (official plugin) | plugin | Official Anthropic plugin that runs parallel agents to review changes and report issues in the terminal or on the pull request. | [https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-review](https://github.com/anthropics/claude-plugins-official/tree/main/plugins/code-review) |
| Context Mode | plugin | Local plugin that keeps tool output out of the context window using a sandbox and SQLite full-text search. | [https://github.com/mksglu/context-mode](https://github.com/mksglu/context-mode) |
| Everything Claude Code | plugin | Explore specialist agents, development skills and engineering conventions. | [https://github.com/affaan-m/ECC](https://github.com/affaan-m/ECC) |
| Matt Pocock Skills | plugin | Select individual engineering practices for discovery, planning, coding and review. | [https://github.com/mattpocock/skills](https://github.com/mattpocock/skills) |
| Ponytail | plugin | Plugin that steers the agent toward the simplest solution and the least code. | [https://github.com/DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) |
| Superpowers | plugin | Agentic skills framework and software development methodology for coding agents. | [https://github.com/obra/superpowers](https://github.com/obra/superpowers) |
| Awesome DESIGN.md | reference-material | Collection of DESIGN.md files describing popular design systems so coding agents can generate a matching UI. | [https://github.com/VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) |
| Awesome Harness Engineering | reference-material | Curated list of agent harness engineering frameworks, libraries, tools and resources. | [https://github.com/yenanjing/awesome-harness-engineering](https://github.com/yenanjing/awesome-harness-engineering) |
| React Bits | reference-material | Open-source library of animated, interactive React and Next.js components. | [https://github.com/DavidHDev/react-bits](https://github.com/DavidHDev/react-bits) |
| Architecture review | skill | Find existing modules whose interfaces could be simplified. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/improve-codebase-architecture/SKILL.md) |
| Brand Guidelines | skill | Applies a brand's colours and typography to artifacts; ships with Anthropic's brand as the example. | [https://github.com/anthropics/skills/blob/main/skills/brand-guidelines/SKILL.md](https://github.com/anthropics/skills/blob/main/skills/brand-guidelines/SKILL.md) |
| Code review | skill | Check a diff for coding standards and fidelity to the original request. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/code-review/SKILL.md) |
| Diagnosing bugs | skill | Reproduce a bug, narrow down its cause and verify a fix with a regression test. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/diagnosing-bugs/SKILL.md) |
| Diagram Design | skill | Diagram skill for coding agents that renders many diagram types as self-contained HTML and SVG. | [https://github.com/cathrynlavery/diagram-design](https://github.com/cathrynlavery/diagram-design) |
| Find Skills | skill | Helps discover and install agent skills by searching with the Skills CLI. | [https://github.com/vercel-labs/skills/blob/main/skills/find-skills/SKILL.md](https://github.com/vercel-labs/skills/blob/main/skills/find-skills/SKILL.md) |
| Frontend Design | skill | Guidance for distinctive, intentional visual design when building or reshaping UI. | [https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md](https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md) |
| Grill me | skill | Stress-test an idea through probing questions before choosing a direction. | [https://github.com/mattpocock/skills/blob/main/skills/productivity/grill-me/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/productivity/grill-me/SKILL.md) |
| Grill with docs | skill | Clarify a design while documenting shared terminology and decisions. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/grill-with-docs/SKILL.md) |
| Impeccable | skill | Design vocabulary for coding agents: polish and critique UI and catch generic AI-looking output before it ships. | [https://github.com/pbakaus/impeccable/blob/main/.claude/skills/impeccable/SKILL.md](https://github.com/pbakaus/impeccable/blob/main/.claude/skills/impeccable/SKILL.md) |
| PPTX | skill | Anthropic's skill for creating and editing PowerPoint presentations. | [https://github.com/anthropics/skills/blob/main/skills/pptx/SKILL.md](https://github.com/anthropics/skills/blob/main/skills/pptx/SKILL.md) |
| Test-driven development | skill | Build a small behavior by starting with a failing test and refactoring after it passes. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/tdd/SKILL.md) |
| Thermo-Nuclear Code Quality Review | skill | Very strict code-quality review skill adapted from the Cursor team's thermo-nuclear review. | [https://github.com/DoubleR2000/thermo-nuclear-code-quality-review](https://github.com/DoubleR2000/thermo-nuclear-code-quality-review) |
| Wayfinder | skill | Explore large initiatives across sessions through linked decision tickets. | [https://github.com/mattpocock/skills/blob/main/skills/engineering/wayfinder/SKILL.md](https://github.com/mattpocock/skills/blob/main/skills/engineering/wayfinder/SKILL.md) |
| Agent Browser | tool | Browser automation CLI for AI agents. | [https://github.com/vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser) |
| Browser Use | tool | Lets AI agents control a real browser to navigate and act on websites. | [https://github.com/browser-use/browser-use](https://github.com/browser-use/browser-use) |
| Graphify | tool | Map codebase relationships and explore dependencies with a knowledge graph. | [https://github.com/Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) |
| Headroom | tool | Compresses tool outputs, logs, files and retrieved chunks before they reach the model, as a library, proxy or MCP server. | [https://github.com/headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom) |
| OpenCode | tool | Open-source terminal coding agent. | [https://github.com/anomalyco/opencode](https://github.com/anomalyco/opencode) |
| Strix | tool | Open-source AI penetration testing agents that find and help fix application vulnerabilities. | [https://github.com/usestrix/strix](https://github.com/usestrix/strix) |
| AI Job Search | workflow | Job search framework on Claude Code that evaluates postings, tailors CVs, writes cover letters and preps interviews. | [https://github.com/ai-job-search-dev/ai-job-search](https://github.com/ai-job-search-dev/ai-job-search) |
| Get Shit Done (GSD) | workflow | Meta-prompting, context engineering and spec-driven development system for Claude Code. | [https://github.com/open-gsd/gsd-core](https://github.com/open-gsd/gsd-core) |
| GitHub Spec Kit | workflow | Develop a feature through specification, planning, tasks and implementation. | [https://github.com/github/spec-kit](https://github.com/github/spec-kit) |

</details>
<!-- library-index:end -->

## Architecture

The catalog is the single source of truth. The toolkit and the page both read it.

```text
plugins/avdhesh/library/catalog.json   Catalog of 57 records (19 included, 38 references)
plugins/avdhesh/library/personal.json  Your entries and hidden IDs (git-ignored)
        |
        +--> toolkit (Python standard library CLI)  -->  terminal search, list, add, hide
        |
        +--> web/index.html template --(toolkit build)--> Library.html (offline page, git-ignored)
```

Plugins and skills sit beside the catalog:

```text
plugins/avdhesh/        Claude Code plugin: skills, agents, resources
plugins/context-bar/    Optional status band (hooks only)
.claude-plugin/         Local marketplace "avdhesh-workbench"
```

## The library page

`Library.html` is one offline file with no server or account needed. It uses hash routes:

| Route | Shows |
|---|---|
| `#/` | Home: search box, Quick start and the stage cards |
| `#/library` | All levels |
| `#/library/L1` to `#/library/L8`, `#/library/U` | One level page with a tile per component type |
| `#/type-guide` | What each component type means and the source labels |
| `#/setup` | Setup Overview: a view-only L1 to L8 lifecycle canvas |
| `#/search`, `#/saved` | Search results and your saved shortlist |
| `#/quick-start` | Where the workspace fits in a project |

Level pages show placeholders for component types that are not filled in yet. The page is still being designed, so this list may change.

![L1 level page](docs/images/workspace-level-l1.png)

*The L1 level page, one tile per component type.*

## Components

### Catalog

Each record has a type (skill, agent, plugin, tool, MCP server, workflow, and so on), a source label and optional stage hints.

| Source label | Meaning |
|---|---|
| Included | A file shipped in this folder (19 records) |
| Reference | A link to an external project, not bundled (38 records) |
| Personal | An entry you added (stored in `personal.json`) |

### Plugin skills (`avdhesh`)

| Skill | What it does |
|---|---|
| `/avdhesh:find` | Compare relevant library options for a task, stage, type or provider |
| `/avdhesh:brief` | Turn an idea into a short requirements brief in chat |
| `/avdhesh:scope` | Separate required changes from optional ideas |
| `/avdhesh:review` | Review supplied evidence against agreed requirements |
| `/avdhesh:orchestrate` | Plan substantial work as parallel Haiku subagents, with failure recovery and validation |
| `/avdhesh:repo-intel` | Understand a repository end to end: map, tool inventory, docs, Claude setup and a restructure proposal |
| `/avdhesh:tools` | Inventory CLIs, MCP servers and cloud, check sign-in, suggest missing tools and install only the ones you approve |
| `/avdhesh:repo-docs` | Create only the documents a repository needs (Level 1, 2 or 3) |
| `/avdhesh:claude-setup` | Set up Claude Code: shared `WORKSPACE.md`, personal git-ignored `CLAUDE.md`, `CLAUDE.example.md` |
| `/avdhesh:claude-restructure` | Propose cleanup of repository structure and Claude instructions |

Skills run only when you invoke them. Their instructions guide the model; they are not a security boundary. Set tool permissions in Claude Code itself.

### Agents

| Agent | Tools | Purpose |
|---|---|---|
| `avdhesh:scope-auditor` | Read, Glob, Grep | Read-only second check of release criteria against project files |
| `avdhesh:repo-analyst` | Read, Glob, Grep | Read-only repository map with tool signals and a recommended documentation level |
| `avdhesh:investigator` | Read, Glob, Grep, Bash | Runs on Opus when a Haiku subagent fails. Finds the cause and returns a corrected brief. Edits no files |

### Resources

Markdown templates and standards in `plugins/avdhesh/resources/`. They are read by the skills and are not executable.

| Resource | Purpose |
|---|---|
| `release-brief.md` | Release brief template |
| `project-instructions.md` | Project instruction template |
| `scope-rule.md` | Scope boundaries |
| `change-workflow.md` | Small-change checklist |
| `orchestration.md` | Orchestration standard, also pasteable into a project `CLAUDE.md` |
| `tool-discovery.md` | Tool and MCP discovery method |
| `doc-levels.md` | Documentation levels 1 to 3 |

### Plugins

| Plugin | Location | Installed by `scripts/install.sh`? |
|---|---|---|
| `avdhesh` | `plugins/avdhesh` | Yes, at user scope |
| `context-bar` | `plugins/context-bar` | No. Optional status band below the input. See its [README](plugins/context-bar/README.md) |

### MCP servers

The workbench bundles **no MCP servers**. The catalog lists three external MCP projects as references only: Context7, GitHub MCP Server and Playwright MCP. Listing them does not install or activate them.

## How to use it

### 1. Open the page

Open `Library.html` in a browser. If you cloned the source, run `python3 toolkit build` first.

### 2. Search from the terminal

```sh
python3 toolkit find "scope creep"
python3 toolkit find "map dependencies" --limit 3
python3 toolkit list --stage L4 --access included
python3 toolkit list --kind mcp
python3 toolkit show graphify
python3 toolkit --help
```

Ranking uses English keywords from names, tags, providers and summaries. Short keywords work best.

### 3. Try the plugin for one session

Run this in a terminal with Claude Code on your PATH:

```sh
claude --plugin-dir ./plugins/avdhesh
```

Then, inside Claude Code:

```text
/avdhesh:find I need to review a change against the agreed release scope.
```

To use the plugin from another project, pass the absolute path to `plugins/avdhesh` instead.

### 4. Install persistently (optional)

```sh
sh scripts/install.sh
```

This validates the catalog and manifests, registers the local marketplace at user scope and installs only the `avdhesh` plugin. Start a fresh Claude Code session afterwards. It needs Python 3.9+ and Claude Code; no pip packages.

## Adding your own entries

1. Open `Library.html`, choose **Add entry**, fill in the form and download the JSON record.
2. Import it from the extracted folder:

   ```sh
   python3 toolkit add path/to/your-entry.json
   ```

3. Rebuild with `python3 toolkit build` and reopen `Library.html`.

Registering a record does not activate its source. To register a real Claude skill, see [`docs/extending.md`](docs/extending.md).

Other commands that change only your personal entries:

```sh
python3 toolkit hide <id>      # hide from recommendations
python3 toolkit unhide <id>    # restore visibility
python3 toolkit remove <id>    # unregister a personal entry (source file is kept)
```

Try the bundled example with `python3 toolkit add examples/component.json`. It writes to `personal.json`.

## Self-evolving tips

The avdhesh plugin includes read-only tip hooks (SessionStart and PostToolUse on Write or Edit) that run `plugins/avdhesh/hooks/evolve-check.sh`. It is shell only. It uses no model and no tokens.

The hook compares your project with a saved snapshot. It looks for new tool signals, new skills or agents, and instruction drift. For example, it finds `cdk.json` for AWS, `*.tf` for Terraform or `databricks.yml` for Databricks.

It shows one tip at a time, for example: "You started using AWS (found cdk.json). Run /avdhesh:repo-intel to update tools, docs and WORKSPACE.md?" It also checks when a tool file is written during a session.

The hook never changes anything by itself. You can answer:

- **Yes** to run the update now.
- **Later** to be asked again.
- **Never** to dismiss that tip.

Every approved update is recorded in `docs/workbench-log.md`, with what changed and why it helps. Snapshots live per user under `~/.claude/avdhesh-workbench/`.

## Development

Run from the repository root:

```sh
python3 toolkit check                         # Validate catalog and shipped paths
python3 toolkit build                         # Regenerate Library.html from web/index.html
python3 -m unittest discover -s tests -v      # Unit tests
python3 toolkit doctor                        # Claude CLI and manifest checks (needs `claude` on PATH)
```

- CI (`.github/workflows/checks.yml`) runs `check`, `build` and the unit tests.
- `toolkit doctor` is not run in CI.
- Edit `web/index.html` to change the page, never `Library.html`.
- Workspace rules: [`WORKSPACE.md`](WORKSPACE.md). To use them with Claude Code, copy [`CLAUDE.example.md`](CLAUDE.example.md) to `CLAUDE.md` (git-ignored) and add your personal rules there. Behaviour checks: [`docs/behavior.md`](docs/behavior.md). Verification notes: [`docs/verification.md`](docs/verification.md). Recovery steps: [`docs/maintenance.md`](docs/maintenance.md).
- Release history: [`CHANGELOG.md`](CHANGELOG.md).

## Privacy and status

- `personal.json` and the generated `Library.html` are git-ignored. Review exports before sharing them.
- The offline page makes no network requests unless you open an external link.
- Anything you send to Claude from the find skill can include catalog records. Never store secrets or client information here.
- Version 0.1.0 is a **private preview** for the owner's use only. No public licence is selected yet, and there is no root `LICENSE` file. Check the distribution terms before sharing.
- Third-party projects in the catalog are links only. Check each project's licence, permissions and privacy before you adopt it.
