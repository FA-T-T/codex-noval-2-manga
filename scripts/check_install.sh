#!/usr/bin/env bash
set -euo pipefail

CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
TARGET="$CODEX_HOME/skills"
missing=0

for name in manga-adaptation-pipeline manga-script-adaptation manga-visual-design manga-image-prompt; do
  if [[ -f "$TARGET/$name/SKILL.md" ]]; then
    printf 'ok: %s\n' "$TARGET/$name/SKILL.md"
  else
    printf 'missing: %s\n' "$TARGET/$name/SKILL.md" >&2
    missing=1
  fi
done

if [[ -e "$TARGET/manga-storyboard-draft" ]]; then
  printf 'warning: old storyboard skill still exists: %s\n' "$TARGET/manga-storyboard-draft" >&2
fi

backend="${MANGA_GPT_IMAGE2_SKILL_ROOT:-$TARGET/gpt-image-2-skill}"
if [[ -f "$backend/scripts/gpt_image_2_skill.cjs" ]]; then
  printf 'ok: render backend %s\n' "$backend"
else
  printf 'missing render backend: %s\n' "$backend" >&2
  missing=1
fi

exit "$missing"
