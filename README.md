# Avdhesh Workbench

**v0.1.0, private preview.** An offline library for finding Claude Code capabilities (skills, agents, plugins, tools, templates and references) for a task, then choosing what to use.

![Library home page](docs/images/workspace-home.png)

*The offline `Library.html` home page (generated from `web/index.html`).*

## Contents

- [What it is](#what-it-is)
- [Architecture](#architecture)
- [The library page](#the-library-page)
- [Components](#components)
- [How to use it](#how-to-use-it)
- [Adding your own entries](#adding-your-own-entries)
- [Development](#development)
- [Privacy and status](#privacy-and-status)

## What it is

The workbench helps you answer questions such as:

- What can I use to understand this unfamiliar repository?
- Which of my tools can review a release without changing files?

It recommends options and compares their limits. It **installs nothing and runs nothing**. Browsing and searching never change your setup.

The levels L1 to L8 describe where a capability is often useful. They are hints, not a required sequence. Any component can be used at any stage.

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
