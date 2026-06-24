#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_SKILL_DIR="$ROOT_DIR/skill/complex-task-orchestrator"
TARGET_DIR="${HOME}/.claude/skills"
TARGET_SKILL_DIR="$TARGET_DIR/complex-task-orchestrator"

mkdir -p "$TARGET_DIR"

if [[ -e "$TARGET_SKILL_DIR" && ! -L "$TARGET_SKILL_DIR" ]]; then
  echo "Refusing to replace non-symlink path:"
  echo "  $TARGET_SKILL_DIR"
  echo "Move or remove it, then rerun this installer."
  exit 1
fi

ln -sfn "$SOURCE_SKILL_DIR" "$TARGET_SKILL_DIR"

echo "Installed Claude Code skill:"
echo "  $TARGET_SKILL_DIR -> $SOURCE_SKILL_DIR"
