#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://githubusercontent.com"
LOCAL_MODE=false

for arg in "$@"; do
  case "$arg" in
    --local|-l)
      LOCAL_MODE=true
      ;;
    --help|-h)
      echo "Usage: install.sh [--local]"
      echo "  --local, -l   Install into ./.claude/skills/ftr/ (project-scoped)"
      echo "  (default)     Install into ~/.claude/skills/ftr/ (global user-scoped)"
      exit 0
      ;;
  esac
done

if [ "$LOCAL_MODE" = true ]; then
  TARGET_DIR=".claude/skills/ftr"
  SCOPE="project-local ($TARGET_DIR)"
else
  TARGET_DIR="$HOME/.claude/skills/ftr"
  SCOPE="global ($TARGET_DIR)"
fi

echo "Installing /ftr Claude Code skill ($SCOPE)..."
mkdir -p "$TARGET_DIR"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$REPO_URL" -o "$TARGET_DIR/SKILL.md"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TARGET_DIR/SKILL.md" "$REPO_URL"
else
  echo "Error: Neither curl nor wget is installed." >&2
  exit 1
fi

echo "Done! Installed to $TARGET_DIR/SKILL.md"
echo "Run '/ftr <your task>' inside Claude Code to start."
