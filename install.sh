#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
manifest="$script_dir/skills-manifest.json"
core_only=0

for arg in "$@"; do
  case "$arg" in
    --core-only) core_only=1 ;;
    *)
      printf 'Unknown argument: %s\nUsage: %s [--core-only]\n' "$arg" "$0" >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "$manifest" ]]; then
  printf 'Manifest missing: %s\n' "$manifest" >&2
  exit 1
fi

if ! command -v npx >/dev/null 2>&1; then
  printf 'npx is required to install skills via vercel-labs/skills.\n' >&2
  exit 1
fi

read_manifest() {
  if command -v jq >/dev/null 2>&1; then
    jq -r --argjson core_only "$core_only" '
      (.agents | join(",")),
      (.packs[] | select($core_only == 0 or .group == "core") | "\(.name)\t\(.source)")
    ' "$manifest"
  elif command -v python3 >/dev/null 2>&1; then
    python3 - "$manifest" "$core_only" <<'PY'
import json, sys
data = json.load(open(sys.argv[1], encoding="utf-8"))
core_only = sys.argv[2] == "1"
print(",".join(data["agents"]))
for p in data["packs"]:
    if not core_only or p.get("group") == "core":
        print(f"{p['name']}\t{p['source']}")
PY
  else
    printf 'Either jq or python3 is required to parse %s\n' "$manifest" >&2
    exit 1
  fi
}

mapfile -t rows < <(read_manifest)
IFS=',' read -r -a agents <<< "${rows[0]}"

agent_flags=()
for a in "${agents[@]}"; do
  agent_flags+=(-a "$a")
done

for ((i = 1; i < ${#rows[@]}; i++)); do
  IFS=$'\t' read -r name source <<< "${rows[i]}"
  if [[ "$source" == "mheci/skills" && -d "$script_dir/skills" ]]; then
    source="$script_dir"
  fi
  printf '\n==> Installing %s (%s)\n' "$name" "$source"
  npx --yes skills add "$source" -g -y --skill '*' "${agent_flags[@]}"
done

printf '\n==> Syncing global AGENTS.md and refs/\n'
"$script_dir/sync-agents.sh"

# Copy per-tool subagent definitions and Antigravity tool map.
if [[ -d "$script_dir/opencode/agents" ]]; then
  mkdir -p "$HOME/.config/opencode/agents"
  cp -f "$script_dir"/opencode/agents/*.md "$HOME/.config/opencode/agents/"
fi
if [[ -d "$script_dir/antigravity/agents" ]]; then
  mkdir -p "$HOME/.gemini/config/agents"
  cp -f "$script_dir"/antigravity/agents/*.md "$HOME/.gemini/config/agents/"
fi
if [[ -d "$script_dir/antigravity/rules" ]]; then
  mkdir -p "$HOME/.gemini/config/rules"
  cp -f "$script_dir"/antigravity/rules/*.md "$HOME/.gemini/config/rules/"
fi

printf '\nDone.\n'
