#!/usr/bin/env bash
# Scaffold a new film project folder from projects/_template.
#
# Usage: new-project.sh <slug>
#   e.g. new-project.sh spring-launch-film

set -euo pipefail

SLUG="${1:?usage: new-project.sh <slug>}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ROOT_DIR="$(cd "$SKILL_DIR/../../.." && pwd)"
TEMPLATE_DIR="$ROOT_DIR/projects/_template"
PROJECT_DIR="$ROOT_DIR/projects/$SLUG"

if [ -e "$PROJECT_DIR" ]; then
  echo "ERROR: $PROJECT_DIR already exists, refusing to overwrite." >&2
  exit 1
fi

mkdir -p "$PROJECT_DIR/prompts" "$PROJECT_DIR/generations" "$PROJECT_DIR/selects" "$PROJECT_DIR/qc"

for f in brief.md voiceover.md film-dna.md storyboard.md shots.json; do
  sed "s/<slug>/$SLUG/g" "$TEMPLATE_DIR/$f" > "$PROJECT_DIR/$f"
done

echo "Created $PROJECT_DIR"
find "$PROJECT_DIR" -maxdepth 2 | sort
