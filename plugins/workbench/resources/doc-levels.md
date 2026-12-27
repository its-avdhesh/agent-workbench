# Documentation levels

Three capability tiers. Pick the lowest level that fits the repository. Levels are tiers, not steps: a project can start at Level 2 or 3 directly if its complexity warrants it.

## Level 1: Basic

For small projects and prototypes (one app, one or two developers, little business logic).

- `README.md`: purpose, setup, run and test commands.
- `CLAUDE.md`: concise project instructions (see `resources/project-instructions.md`).
- `architecture.md`: only if the layout is not obvious from the tree.
- `docs/tools.md`: tool inventory. CLIs, MCP servers and cloud the project uses, with installed, signed-in and suggested status.
- `docs/workbench-log.md`: history of approved workbench updates: what changed and why.

## Level 2: Detailed

For medium apps, several services, or real business logic.

Adds everything in Level 1, plus:

- Frontend and backend detail (key modules, routing, state).
- API docs (endpoints, payloads, errors), generated or hand-written.
- `database-schema.md`: tables or collections, relations, migrations.
- Service and dependency map: which parts call which, and external dependencies.
- Auth: how users and services authenticate.
- `deployment.md`: environments, build and release steps.
- `development-guidelines.md`: conventions, review rules, branching.
- A fuller `CLAUDE.md`.

## Level 3: Advanced

For large, enterprise or distributed systems.

Adds everything in Level 2, plus:

- Several architecture docs (system context, containers, components).
- Inter-service communication: protocols, queues, contracts, failure modes.
- Cloud and infrastructure architecture.
- Security and access control: roles, data classes, secrets handling.
- Data-flow and integration diagrams.
- Advanced dependency analysis: versions, ownership, upgrade risk.
- Operational guidelines: monitoring, alerts, runbooks, on-call.
- Full agent context: a complete `CLAUDE.md` plus linked area notes.

## Candidate documents

- `PRD.md` and `BRD.md`: only when product or business intent is evident from the repo or given by the user. Never invent requirements.
- `architecture.md`, `technical-specification.md`, API docs, `database-schema.md`, `development-guidelines.md`, `deployment.md`, `CLAUDE.md`.
- `docs/tools.md`: tool inventory (CLIs, MCP servers, cloud). Included at every level.
- `docs/workbench-log.md`: history of approved workbench updates (what changed and why). Included at every level.

Write only what the level warrants. Skip any document with nothing real to say.

## Quality rules

- Reflect the actual repository. Cite real paths, commands and names.
- Use one consistent structure across documents (title, short purpose line, sections, open questions).
- Do not repeat content across documents. Link to the owning document instead.
- Write for humans and AI agents: short sentences, concrete facts, no filler.
- Mark unknowns as open questions. Do not guess.
- Note how to keep docs in sync: list the source files each document depends on and say to update it when they change.
