# Delete Codex history sessions from an Oh My Zsh plugin.

function codex-delete-session() {
  emulate -L zsh
  setopt pipefail nounset

  local session_id="${1:-}"
  local codex_home_dir="${CODEX_HOME:-$HOME/.codex}"
  local history_cli_default="$codex_home_dir/skills/CDA0427B-24B9-46B2-ACDC-8D879B6FCF32/scripts/history-cli.js"
  local history_cli="${CODEX_HISTORY_CLI:-$history_cli_default}"

  if [[ -z "$session_id" ]]; then
    echo "Usage: codex-delete-session <session-id>" >&2
    return 2
  fi

  if (( ! $+commands[node] )); then
    echo "node command not found in PATH" >&2
    return 1
  fi

  if [[ ! -f "$history_cli" ]]; then
    echo "history-cli.js not found: $history_cli" >&2
    return 1
  fi

  node "$history_cli" delete --session-id "$session_id" --force --json
}

alias codex-del-session='codex-delete-session'
