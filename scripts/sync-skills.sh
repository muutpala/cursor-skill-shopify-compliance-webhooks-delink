#!/usr/bin/env bash
# Copy the canonical Cursor skill tree into .claude/skills (same files, both IDEs).
# Usage: ./scripts/sync-skills.sh

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_NAME="shopify-compliance-webhooks-delink"
SRC="$ROOT/.cursor/skills/${SKILL_NAME}"
DST_PARENT="$ROOT/.claude/skills"

if [[ ! -d "$SRC" ]]; then
  echo "Canonical skill not found: $SRC" >&2
  exit 1
fi

mkdir -p "$DST_PARENT"
rm -rf "${DST_PARENT}/${SKILL_NAME}"
cp -R "$SRC" "$DST_PARENT/"

echo "Synced .cursor/skills/${SKILL_NAME} → .claude/skills/${SKILL_NAME}"
