#!/usr/bin/env bash
# Scaffold a new voiceover project folder from voiceovers/projects/_template.
# Never overwrites an existing project; auto-increments to <slug>-vNN instead.
#
# Usage: new-vo-project.sh <slug>
#   e.g. new-vo-project.sh spring-launch-narration

set -euo pipefail

BASE_SLUG="${1:?usage: new-vo-project.sh <slug>}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ROOT_DIR="$(cd "$SKILL_DIR/../../.." && pwd)"
PROJECTS_DIR="$ROOT_DIR/voiceovers/projects"
TEMPLATE_DIR="$PROJECTS_DIR/_template"

SLUG="$BASE_SLUG"
if [ -e "$PROJECTS_DIR/$SLUG" ]; then
  N=2
  while [ -e "$PROJECTS_DIR/${BASE_SLUG}-v$(printf '%02d' "$N")" ]; do
    N=$((N + 1))
  done
  SLUG="${BASE_SLUG}-v$(printf '%02d' "$N")"
  echo "NOTE: $PROJECTS_DIR/$BASE_SLUG already exists; creating $SLUG instead (never overwriting a prior project)." >&2
fi

PROJECT_DIR="$PROJECTS_DIR/$SLUG"
CREATED_AT="$(date +%Y-%m-%d)"

mkdir -p "$PROJECT_DIR/previews" "$PROJECT_DIR/takes"

for f in script.txt direction.md qc.md; do
  sed "s/<slug>/$SLUG/g" "$TEMPLATE_DIR/$f" > "$PROJECT_DIR/$f"
done
sed -e "s/<slug>/$SLUG/g" -e "s/<created_at>/$CREATED_AT/g" "$TEMPLATE_DIR/manifest.json" > "$PROJECT_DIR/manifest.json"

echo "Created $PROJECT_DIR"
find "$PROJECT_DIR" -maxdepth 2 | sort
