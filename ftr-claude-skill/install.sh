#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-global}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_SKILL="$SCRIPT_DIR/.claude/skills/ftr/SKILL.md"

if [[ "$MODE" == "--local" || "$MODE" == "local" ]]; then
  DEST_DIR="$(pwd)/.claude/skills/ftr"
  SCOPE="project-local ($DEST_DIR)"
else
  DEST_DIR="$HOME/.claude/skills/ftr"
  SCOPE="global ($DEST_DIR)"
fi

mkdir -p "$DEST_DIR"
cp "$SRC_SKILL" "$DEST_DIR/SKILL.md"

echo "✅ Installed /ftr skill to $SCOPE"
echo "👉 Run 'claude' in any project and type: /ftr <your task>"
