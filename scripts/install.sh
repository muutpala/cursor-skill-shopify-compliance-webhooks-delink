#!/usr/bin/env bash
# Install the Delink Shopify compliance skill into a Shopify app repo.
# Usage: ./scripts/install.sh [TARGET] [--full]
#        ./scripts/install.sh --full [TARGET]

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_NAME="shopify-compliance-webhooks-delink"
SKILL_SRC="$ROOT/.cursor/skills/${SKILL_NAME}"

TARGET=""
FULL=0

usage() {
  cat <<EOF
Install the Delink Shopify compliance skill into a Shopify app repo.

Usage:
  $(basename "$0") [TARGET] [--full]
  $(basename "$0") --full [TARGET]

TARGET defaults to the current directory. Must be your Shopify app, not this
skill repository.

  --full      Also copy AGENTS.md and GitHub Copilot instruction files.
              Skips AGENTS.md and copilot-instructions.md if they already exist.
  -h, --help  Show this help.
EOF
}

for arg in "$@"; do
  case "$arg" in
    -h|--help)
      usage
      exit 0
      ;;
    --full)
      FULL=1
      ;;
    -*)
      echo "Unknown option: $arg" >&2
      usage >&2
      exit 1
      ;;
    *)
      if [[ -n "$TARGET" ]]; then
        echo "Unexpected argument: $arg" >&2
        usage >&2
        exit 1
      fi
      TARGET="$arg"
      ;;
  esac
done

TARGET="${TARGET:-.}"

if [[ ! -d "$TARGET" ]]; then
  echo "Target directory not found: $TARGET" >&2
  exit 1
fi

TARGET="$(cd "$TARGET" && pwd)"

if [[ "$TARGET" -ef "$ROOT" ]]; then
  echo "Refusing to install into this skill repository. Pass your Shopify app path:" >&2
  echo "  $0 /path/to/your-shopify-app [--full]" >&2
  exit 1
fi

if [[ ! -d "$SKILL_SRC" ]]; then
  echo "Skill source not found: $SKILL_SRC" >&2
  exit 1
fi

if [[ ! -f "$TARGET/shopify.app.toml" ]]; then
  echo "Warning: no shopify.app.toml in $TARGET (is this a Shopify CLI app?)" >&2
fi

echo "Installing skill to $TARGET"

install_skill() {
  local dest="$1"
  mkdir -p "$dest"
  rm -rf "${dest}/${SKILL_NAME}"
  cp -R "$SKILL_SRC" "${dest}/"
  echo "  ${dest#"$TARGET"/}/${SKILL_NAME}/"
}

install_skill "$TARGET/.cursor/skills"
install_skill "$TARGET/.claude/skills"

if [[ "$FULL" -eq 1 ]]; then
  if [[ -f "$TARGET/AGENTS.md" ]]; then
    echo "  AGENTS.md already exists — merge content from $ROOT/AGENTS.md manually"
  else
    cp "$ROOT/AGENTS.md" "$TARGET/AGENTS.md"
    echo "  AGENTS.md"
  fi

  mkdir -p "$TARGET/.github/instructions"

  if [[ -f "$TARGET/.github/copilot-instructions.md" ]]; then
    echo "  .github/copilot-instructions.md already exists — merge Delink section manually"
  else
    mkdir -p "$TARGET/.github"
    cp "$ROOT/.github/copilot-instructions.md" "$TARGET/.github/copilot-instructions.md"
    echo "  .github/copilot-instructions.md"
  fi

  cp "$ROOT/.github/instructions/delink-shopify-compliance.instructions.md" \
    "$TARGET/.github/instructions/"
  echo "  .github/instructions/delink-shopify-compliance.instructions.md"
fi

echo ""
echo "Done. In your Shopify app, ask your AI:"
echo "  Set up Delink for Shopify compliance webhooks"
echo ""
echo "Claude Code: /shopify-compliance-webhooks-delink"
