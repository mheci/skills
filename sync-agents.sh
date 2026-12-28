#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
agents_dir="$HOME/.agents"
canonical="$agents_dir/AGENTS.md"

mkdir -p "$agents_dir"
resolved_agents_dir="$(cd "$agents_dir" && pwd -P)"

# If run from a repo checkout rather than ~/.agents, stage AGENTS.md, refs/, and sync scripts first.
if [[ "$script_dir" != "$resolved_agents_dir" ]]; then
  cp -f "$script_dir/AGENTS.md" "$canonical"
  if [[ -d "$script_dir/refs" ]]; then
    mkdir -p "$agents_dir/refs"
    cp -f "$script_dir"/refs/*.md "$agents_dir/refs/"
  fi
  for s in sync-agents.sh sync-agents.ps1; do
    if [[ -f "$script_dir/$s" ]]; then
      cp -f "$script_dir/$s" "$agents_dir/$s"
    fi
  done
  chmod +x "$agents_dir/sync-agents.sh"
  printf 'Staged AGENTS.md and refs/ into %s\n' "$agents_dir"
fi

if [[ ! -f "$canonical" ]]; then
  printf 'Canonical file missing: %s\n' "$canonical" >&2
  exit 1
fi

targets=(
  "$HOME/.config/opencode/AGENTS.md"
  "$HOME/.codex/AGENTS.md"
  "$HOME/.gemini/config/AGENTS.md"
)

for target in "${targets[@]}"; do
  mkdir -p "$(dirname "$target")"
  ln -sfn "$canonical" "$target"
  printf 'Symlinked: %s -> %s\n' "$target" "$canonical"
done
