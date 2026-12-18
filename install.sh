#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOSTACK_TARGET:-$HOME/.agents/skills}"
LINK_CLAUDE=false
LINK_CODEX=false
INSTALL_EXTERNAL=false

usage() {
  cat <<EOF
Usage: ./install.sh [options]

Symlinks all skills in hostack/skills/ into \$HOSTACK_TARGET (default: ~/.agents/skills).

Options:
  --target <dir>     Override target skills directory (default: ~/.agents/skills)
  --claude           Also symlink into ~/.claude/skills
  --codex            Also symlink into ~/.codex/skills
  --external         Install external packs declared in stack.json via npx skills
  -h, --help         Show this help
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET_DIR="$2"; shift 2 ;;
    --claude) LINK_CLAUDE=true; shift ;;
    --codex) LINK_CODEX=true; shift ;;
    --external) INSTALL_EXTERNAL=true; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

link_into() {
  local dest="$1"
  mkdir -p "$dest"
  local count=0
  for skill_dir in "$REPO_DIR"/skills/*; do
    [[ -d "$skill_dir" ]] || continue
    local name
    name="$(basename "$skill_dir")"
    ln -sfn "$skill_dir" "$dest/$name"
    count=$((count + 1))
  done
  echo "Linked $count hostack skills into $dest"
}

link_into "$TARGET_DIR"
$LINK_CLAUDE && link_into "$HOME/.claude/skills"
$LINK_CODEX && link_into "$HOME/.codex/skills"

if $INSTALL_EXTERNAL; then
  echo "Installing external packs from stack.json..."
  npx --yes skills add pbakaus/impeccable
  npx --yes skills add stablyai/orca
  npx --yes skills add vercel-labs/skills
  echo "Note: install chrome-devtools-plugin and modern-web-guidance-plugin via your harness plugin manager."
fi
