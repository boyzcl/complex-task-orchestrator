#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROJECT_SKILL_LINK="$ROOT_DIR/.claude/skills/complex-task-orchestrator"
PROJECT_SKILL_TARGET="../../skill/complex-task-orchestrator"

bash -n "$ROOT_DIR/scripts/install-codex-skill.sh"
bash -n "$ROOT_DIR/scripts/install-claude-code-skill.sh"
bash -n "$ROOT_DIR/scripts/check-repo.sh"

required_files=(
  "$ROOT_DIR/README.md"
  "$ROOT_DIR/README_EN.md"
  "$ROOT_DIR/docs/claude-code-compatibility.md"
  "$ROOT_DIR/skill/complex-task-orchestrator/SKILL.md"
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "Missing required file: $file" >&2
    exit 1
  fi
done

if [[ ! -L "$PROJECT_SKILL_LINK" ]]; then
  echo "Expected project skill entry to be a symlink: $PROJECT_SKILL_LINK" >&2
  exit 1
fi

if [[ "$(readlink "$PROJECT_SKILL_LINK")" != "$PROJECT_SKILL_TARGET" ]]; then
  echo "Unexpected project skill symlink target:" >&2
  echo "  got:      $(readlink "$PROJECT_SKILL_LINK")" >&2
  echo "  expected: $PROJECT_SKILL_TARGET" >&2
  exit 1
fi

if grep -RInE '(/[U]sers/|/home/[A-Za-z0-9._-]+/|[A-Za-z]:\\Users\\)' \
  "$ROOT_DIR/README.md" \
  "$ROOT_DIR/README_EN.md" \
  "$ROOT_DIR/docs" \
  "$ROOT_DIR/skill" \
  "$ROOT_DIR/scripts"; then
  echo "Found local absolute paths in public repository files." >&2
  exit 1
fi

echo "Repository check passed."
