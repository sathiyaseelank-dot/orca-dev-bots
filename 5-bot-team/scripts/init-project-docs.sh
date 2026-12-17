#!/usr/bin/env bash
set -euo pipefail

# Bootstrap ORCA sprint, phase, and UI spec directories in a target project repository.
TARGET_DIR="${1:-.}"
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../templates" && pwd)"

mkdir -p "$TARGET_DIR/docs/sprints" \
         "$TARGET_DIR/docs/phases" \
         "$TARGET_DIR/docs/ui-specs" \
         "$TARGET_DIR/docs/templates"

# Copy each planning template, keeping any file the project already has.
for template in "$TEMPLATE_DIR"/*.md; do
  target="$TARGET_DIR/docs/templates/$(basename "$template")"
  if [ ! -e "$target" ]; then
    cp "$template" "$target"
  fi
done

if [ ! -f "$TARGET_DIR/docs/DESIGN_SYSTEM.md" ]; then
  cat << 'EOF' > "$TARGET_DIR/docs/DESIGN_SYSTEM.md"
# Project Design System

Maintained by `fullstack-dev-bot` and used by `ui-ux-bot` and `qa-bot` for visual checks.

## 1. Brand & Color Tokens
- Primary / Accent: `<TBD>`
- Neutral Surface / Canvas: `<TBD>`
- Semantic Status (Healthy / Warning / Critical): `<TBD>`

## 2. Typography & Spacing Scale
- Font Family: `<TBD>`
- Scale: `4px, 8px, 12px, 16px, 24px, 32px`

## 3. Reusable UI Primitives
- `<Button />`, `<Card />`, `<Table />`, `<Modal />`, `<Badge />`
EOF
fi

echo "Initialized ORCA docs structure in $TARGET_DIR/docs/"
