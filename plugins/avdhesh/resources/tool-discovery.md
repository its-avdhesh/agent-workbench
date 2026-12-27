# Tool discovery

Reference for the tools skill. Run only the read-only commands here during inventory.

## CLI table

Type `cloud` means a cloud provider CLI. Type `CLI` means any other tool.

| Tool | Type | Detect | Version | Read-only auth check | Install hint |
| --- | --- | --- | --- | --- | --- |
| GitHub (gh) | CLI | `command -v gh` | `gh --version` | `gh auth status` | `brew install gh` |
| Azure (az) | cloud | `command -v az` | `az version` | `az account show` | `brew install azure-cli` |
| AWS (aws) | cloud | `command -v aws` | `aws --version` | `aws sts get-caller-identity` | `brew install awscli` |
| Google Cloud (gcloud) | cloud | `command -v gcloud` | `gcloud --version` | `gcloud auth list` | `brew install --cask google-cloud-sdk` |
| Databricks | cloud | `command -v databricks` | `databricks --version` | `databricks current-user me` | `brew tap databricks/tap && brew install databricks` |
| Kubernetes (kubectl) | CLI | `command -v kubectl` | `kubectl version --client` | `kubectl config current-context` | `brew install kubectl` |
| Terraform | CLI | `command -v terraform` | `terraform version` | none (uses cloud CLI credentials) | `brew install terraform` |
| Docker | CLI | `command -v docker` | `docker --version` | `docker info` | `brew install --cask docker` |
| Node (node/npm) | CLI | `command -v node` | `node --version` | `npm whoami` (registry only) | `brew install node` |
| Python | CLI | `command -v python3` | `python3 --version` | none | `brew install python` |

## MCP servers

- List with `claude mcp list`. Report names and status only.
- Known MCP servers:

| MCP server | Name in list | Suggest when |
| --- | --- | --- |
| Figma | `figma` | `*.fig` links or `figma.com` URLs, or any frontend work |

- No other known server is listed here. If a project needs a tool with no known server, say none.
- Design tools: the Figma MCP server is the design tool for frontend work. Check it is listed before recommending design-first.

## Project signals

| Signal | Points to |
| --- | --- |
| `*.tf`, `.terraform.lock.hcl` | Terraform |
| `databricks.yml`, `.databricks/` | Databricks |
| `azure-pipelines.yml`, `*.bicep` | Azure |
| `.github/workflows/` | GitHub Actions |
| `k8s/`, `Chart.yaml`, `values.yaml` | Kubernetes or Helm |
| `Dockerfile`, `docker-compose.yml` | Docker |
| `package.json` | Node |
| `pyproject.toml`, `requirements.txt` | Python |
| `*.fig` links, `figma.com` URLs | Figma (design) |

## Inventory and suggestions

1. Use the repo map if repo-intel passed one. Otherwise read the signal files above.
2. For each tool found, run its detect, version and auth check. Record installed and signed in.
3. Mark each tool as `in use` (needed and installed), or `suggested` (needed but missing).
4. Each suggestion gives the evidence path, for example "databricks.yml found, so suggest the Databricks CLI".

## Approval and install

1. Show the suggestion list. Ask the user to approve each tool by name.
2. Mark declined tools as `declined`. Do nothing with them.
3. For each approved tool, run its install hint on its own. Never run a bulk install.
4. If a login is needed, suggest `! <command>` for the user to run.
5. Re-run the tool's version and auth check after install. Report the result.

## docs/tools.md

Write this file in the user's project after the approval step.

| Tool | Type | Needed because | Installed | Signed in | Status |
| --- | --- | --- | --- | --- | --- |
| Databricks CLI | cloud | `databricks.yml` | yes | no | suggested |

- Status is `in use`, `suggested` or `declined`.
- If the file does not exist, create it with a short title and this table.
- If the file exists, read it first. Update only the rows this run covers. Keep other rows and any text the user wrote.
- Show a diff of the proposed change for an existing file. Write it only after the user confirms.

## Cloud and infrastructure procedure

1. Discover the provider and environment from signals and config files.
2. Inspect existing resources read-only (list, describe, show, plan without apply).
3. Propose what to create or change, with cost and risk.
4. Wait for explicit approval from the user.
5. Apply only after approval.
6. Validate with read-only checks.

Rules:

- State the target account, subscription, project and environment before any command that touches them.
- Never touch production without explicit approval.
- Never run destructive or expensive operations without explicit approval.
- Never log in, install, or change config during discovery. Suggest `! <command>` for interactive logins.
