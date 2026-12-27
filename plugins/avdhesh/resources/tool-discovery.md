# Tool discovery

Reference for the tools skill. Run only the read-only commands here.

## CLI table

| Tool | Detect | Version | Read-only auth check | Install hint |
| --- | --- | --- | --- | --- |
| GitHub (gh) | `command -v gh` | `gh --version` | `gh auth status` | `brew install gh` |
| Azure (az) | `command -v az` | `az version` | `az account show` | `brew install azure-cli` |
| AWS (aws) | `command -v aws` | `aws --version` | `aws sts get-caller-identity` | `brew install awscli` |
| Google Cloud (gcloud) | `command -v gcloud` | `gcloud --version` | `gcloud auth list` | `brew install --cask google-cloud-sdk` |
| Databricks | `command -v databricks` | `databricks --version` | `databricks current-user me` | `brew tap databricks/tap && brew install databricks` |
| Kubernetes (kubectl) | `command -v kubectl` | `kubectl version --client` | `kubectl config current-context` | `brew install kubectl` |
| Terraform | `command -v terraform` | `terraform version` | none (uses cloud CLI credentials) | `brew install terraform` |
| Docker | `command -v docker` | `docker --version` | `docker info` | `brew install --cask docker` |
| Node (node/npm) | `command -v node` | `node --version` | `npm whoami` (registry only) | `brew install node` |
| Python | `command -v python3` | `python3 --version` | none | `brew install python` |

## MCP servers

- List with `claude mcp list`. Report names and status only.
- Design tools: a Figma MCP server (`figma`) is the design tool for frontend work. Check it is listed before recommending design-first.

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
