#!/usr/bin/env bash
# Sync canonical Claude skills → Cursor Cloud skills.
# Source of truth: .claude/skills/
# Target:          .cursor/skills/
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/.claude/skills"
DST="$ROOT/.cursor/skills"

if [[ ! -d "$SRC" ]]; then
  echo "Missing source: $SRC" >&2
  exit 1
fi

mkdir -p "$DST"

# Remove skills that no longer exist in the Claude source of truth.
shopt -s nullglob
for existing in "$DST"/*/; do
  name="$(basename "$existing")"
  if [[ ! -d "$SRC/$name" ]]; then
    rm -rf "$existing"
  fi
done

# Copy/refresh each skill directory.
for skill in "$SRC"/*/; do
  name="$(basename "$skill")"
  rm -rf "$DST/$name"
  mkdir -p "$DST/$name"
  cp -a "$skill." "$DST/$name/"
done

echo "Synced $SRC → $DST"
find "$DST" -name SKILL.md | sort
