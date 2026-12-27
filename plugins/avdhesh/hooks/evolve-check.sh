#!/bin/sh
# Avdhesh Workbench evolve check. Shell only, no model, never changes the project.
#
#   evolve-check.sh check [SessionStart|PostToolUse] [--quiet-if-same]
#   evolve-check.sh snapshot
#   evolve-check.sh dismiss <tip-id> [<tip-id> ...]
#
# Hook mode prints ONE JSON object when something new appeared. Always exits 0.

label_of() {
  case "$1" in
    aws) echo "AWS" ;;
    terraform) echo "Terraform" ;;
    databricks) echo "Databricks" ;;
    azure) echo "Azure" ;;
    gcloud) echo "Google Cloud" ;;
    docker) echo "Docker" ;;
    kubernetes) echo "Kubernetes" ;;
    github-actions) echo "GitHub Actions" ;;
    node) echo "Node" ;;
    python) echo "Python" ;;
    mcp-config) echo "MCP config" ;;
    workspace-md) echo "WORKSPACE.md" ;;
    claude-md) echo "CLAUDE.md" ;;
    *) echo "$1" ;;
  esac
}

# Writes CUR: one line per signal, "signal evidence". Count signals: "skills:N", "agents:N".
detect() {
  CUR="$TMP/current"
  LIST="$TMP/list"
  find "$PROJECT" -maxdepth 3 \( -name .git -o -name node_modules -o -name .venv -o -name dist -o -name build \) -prune -o -print 2>/dev/null > "$LIST"
  : > "$CUR"
  while read -r sig pat; do
    ev=$(grep -E "$pat" "$LIST" 2>/dev/null | head -n 1)
    if [ -n "$ev" ]; then
      printf '%s %s\n' "$sig" "${ev#"$PROJECT"/}" >> "$CUR"
    fi
  done <<'PATTERNS'
aws /(cdk\.json|serverless\.yml|samconfig\.toml)$
terraform \.tf$
databricks /(databricks\.yml|\.databricks)$
azure /(azure-pipelines\.yml|\.bicep)$
gcloud /(app\.yaml|cloudbuild\.yaml)$
docker /(Dockerfile|docker-compose\.yml)$
kubernetes /(Chart\.yaml|k8s)$
github-actions /\.github/workflows$
node /package\.json$
python /(pyproject\.toml|requirements\.txt)$
mcp-config /\.mcp\.json$
PATTERNS
  if [ -f "$PROJECT/WORKSPACE.md" ]; then printf '%s %s\n' workspace-md WORKSPACE.md >> "$CUR"; fi
  if [ -f "$PROJECT/CLAUDE.md" ]; then printf '%s %s\n' claude-md CLAUDE.md >> "$CUR"; fi

  n=0
  for f in "$PROJECT"/.claude/skills/*/SKILL.md; do
    if [ -f "$f" ]; then n=$((n + 1)); fi
  done
  if [ "$n" -gt 0 ]; then echo "skills:$n" >> "$CUR"; fi

  n=0
  for f in "$PROJECT"/.claude/agents/*.md; do
    if [ -f "$f" ]; then n=$((n + 1)); fi
  done
  if [ "$n" -gt 0 ]; then echo "agents:$n" >> "$CUR"; fi

  cut -d' ' -f1 "$CUR" > "$TMP/cursigs"
}

add_tip() {
  if grep -qxF "$1" "$DISMISSED" 2>/dev/null; then return 0; fi
  if [ -z "$IDS" ]; then
    IDS="$1"
    TEXT="$2"
  else
    IDS="$IDS $1"
    TEXT="$TEXT; $2"
  fi
}

emit() {
  msg="Avdhesh Workbench tip — show this to the user in one line at the start of your reply: Your project changed: $TEXT. Run /avdhesh:repo-intel to update tools, docs and WORKSPACE.md? Options: yes / later / never. If the user says never, run: sh '$SELF' dismiss $IDS. If yes, run /avdhesh:repo-intel; after its approved changes are applied, run: sh '$SELF' snapshot."
  esc=$(printf '%s' "$msg" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' | tr '\t\r\n' '   ')
  printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$EVENT" "$esc"
}

diff_and_tip() {
  IDS=""
  TEXT=""

  while read -r sig ev; do
    [ -n "$sig" ] || continue
    case "$sig" in
      skills:*|agents:*) continue ;;
    esac
    if ! grep -qxF "$sig" "$SNAP"; then
      case "$sig" in
        workspace-md|claude-md) add_tip "add:$sig" "added $(label_of "$sig")" ;;
        *) add_tip "add:$sig" "started using $(label_of "$sig") (found $ev)" ;;
      esac
    fi
  done < "$CUR"

  while read -r sig; do
    [ -n "$sig" ] || continue
    case "$sig" in
      skills:*|agents:*) continue ;;
    esac
    if ! grep -qxF "$sig" "$TMP/cursigs"; then
      case "$sig" in
        workspace-md|claude-md) add_tip "remove:$sig" "removed $(label_of "$sig")" ;;
        *) add_tip "remove:$sig" "stopped using $(label_of "$sig")" ;;
      esac
    fi
  done < "$SNAP"

  for kind in skills agents; do
    cur=$(sed -n "s/^$kind:\([0-9]*\).*/\1/p" "$CUR" | head -n 1)
    cur=${cur:-0}
    prev=$(sed -n "s/^$kind:\([0-9]*\).*/\1/p" "$SNAP" | head -n 1)
    prev=${prev:-0}
    if [ "$cur" -gt "$prev" ]; then
      d=$((cur - prev))
      if [ "$d" -eq 1 ]; then noun=${kind%s}; else noun=$kind; fi
      add_tip "add:$kind" "$d new $noun"
    elif [ "$cur" -eq 0 ] && [ "$prev" -gt 0 ]; then
      add_tip "remove:$kind" "removed all $kind"
    fi
  done

  [ -n "$IDS" ] || return 0
  if [ "$QUIET" -eq 1 ] && [ "$IDS" = "$(cat "$LASTTIP" 2>/dev/null)" ]; then return 0; fi
  printf '%s\n' "$IDS" > "$LASTTIP"
  emit
}

cmd_check() {
  EVENT="${CLAUDE_HOOK_EVENT:-SessionStart}"
  QUIET=0
  for a in "$@"; do
    case "$a" in
      SessionStart|PostToolUse) EVENT="$a" ;;
      --quiet-if-same) QUIET=1 ;;
    esac
  done
  case "$EVENT" in
    SessionStart|PostToolUse) ;;
    *) EVENT=SessionStart ;;
  esac

  detect
  # First run is the baseline: save silently.
  if [ ! -f "$SNAP" ]; then
    cut -d' ' -f1 "$CUR" | sort > "$SNAP"
    return 0
  fi
  diff_and_tip
}

cmd_snapshot() {
  detect
  cut -d' ' -f1 "$CUR" | sort > "$SNAP"
  echo "Snapshot saved"
}

cmd_dismiss() {
  for id in "$@"; do
    case "$id" in
      add:[a-z0-9-]*|remove:[a-z0-9-]*) ;;
      *) continue ;;
    esac
    grep -qxF "$id" "$DISMISSED" 2>/dev/null || printf '%s\n' "$id" >> "$DISMISSED"
  done
  echo "Dismissed"
}

main() {
  cmd="${1:-check}"
  if [ "$#" -gt 0 ]; then shift; fi

  self_dir=$(cd "$(dirname "$0")" 2>/dev/null && pwd) || return 0
  SELF="$self_dir/$(basename "$0")"

  PROJECT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
  BASE="${AVDHESH_STATE_DIR:-${HOME:-/tmp}/.claude/avdhesh-workbench}"
  STATE="$BASE/$(printf '%s' "$PROJECT" | sed 's#/#_#g')"
  mkdir -p "$STATE" 2>/dev/null || return 0
  SNAP="$STATE/snapshot"
  DISMISSED="$STATE/dismissed"
  LASTTIP="$STATE/lasttip"

  TMP=$(mktemp -d 2>/dev/null) || return 0
  trap 'rm -rf "$TMP"' EXIT

  case "$cmd" in
    check) cmd_check "$@" ;;
    snapshot) cmd_snapshot ;;
    dismiss) cmd_dismiss "$@" ;;
  esac
  return 0
}

main "$@" 2>/dev/null
exit 0
