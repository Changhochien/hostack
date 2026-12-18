#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOSTACK_TARGET:-$HOME/.agents/skills}"
AUTO_DETECT=true
LINK_CLAUDE=false
LINK_CODEX=false
LINK_MCODE=false
INSTALL_EXTERNAL=false

usage() {
  cat <<EOF
Usage: ./install.sh [options]

Symlinks all skills in hostack/skills/ into ~/.agents/skills and any detected
agent skill directories (~/.claude/skills, ~/.codex/skills, ~/.minimax/skills).

Options:
  --target <dir>     Override primary target directory (default: ~/.agents/skills)
  --no-auto          Only link into --target (plus any explicitly requested agents)
  --claude           Link into ~/.claude/skills (Claude Code)
  --codex            Link into ~/.codex/skills (Codex)
  --mcode            Link into ~/.minimax/skills (MiniMax Code / mcode)
  --external         Install external packs declared in stack.json via npx skills
  -h, --help         Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET_DIR="$2"; shift 2 ;;
    --no-auto) AUTO_DETECT=false; shift ;;
    --claude) LINK_CLAUDE=true; shift ;;
    --codex) LINK_CODEX=true; shift ;;
    --mcode) LINK_MCODE=true; shift ;;
    --external) INSTALL_EXTERNAL=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if $AUTO_DETECT; then
  [[ -d "$HOME/.claude" ]] && LINK_CLAUDE=true
  [[ -d "$HOME/.codex" ]] && LINK_CODEX=true
  [[ -d "$HOME/.minimax" ]] && LINK_MCODE=true
fi

link_into() {
  local dest="$1"
  mkdir -p "$dest"

  # Prune stale symlinks that point into this repo's skills/ dir
  local pruned=0
  for existing in "$dest"/*; do
    [[ -L "$existing" ]] || continue
    local target
    target="$(readlink "$existing")"
    if [[ "$target" == "$REPO_DIR/skills/"* ]] && [[ ! -d "$target" ]]; then
      rm -f "$existing"
      pruned=$((pruned + 1))
    fi
  done

  local count=0
  for skill_dir in "$REPO_DIR"/skills/*; do
    [[ -d "$skill_dir" ]] || continue
    local name
    name="$(basename "$skill_dir")"
    ln -sfn "$skill_dir" "$dest/$name"
    count=$((count + 1))
  done
  if (( pruned > 0 )); then
    echo "Linked $count hostack skills into $dest (pruned $pruned stale links)"
  else
    echo "Linked $count hostack skills into $dest"
  fi
}

link_agents_into() {
  local dest="$1"
  mkdir -p "$dest"
  local count=0
  for agent_file in "$REPO_DIR"/agents/*.md; do
    [[ -f "$agent_file" ]] || continue
    local name
    name="$(basename "$agent_file")"
    ln -sfn "$agent_file" "$dest/$name"
    count=$((count + 1))
  done
  echo "Linked $count hostack agents into $dest"
}

link_into "$TARGET_DIR"
if $LINK_CLAUDE; then
  link_into "$HOME/.claude/skills"
  link_agents_into "$HOME/.claude/agents"
fi
$LINK_CODEX && link_into "$HOME/.codex/skills"
$LINK_MCODE && link_into "$HOME/.minimax/skills"

if $INSTALL_EXTERNAL; then
  echo "Installing external packs from stack.json..."
  npx --yes skills add pbakaus/impeccable
  npx --yes skills add stablyai/orca
  npx --yes skills add vercel-labs/skills
  echo "Note: install chrome-devtools-plugin and modern-web-guidance-plugin via your harness plugin manager."
fi
