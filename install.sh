#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
TARGET="$CODEX_HOME/skills"

mkdir -p "$TARGET"

printf 'Installing codex-noval-2-manga skills into %s\n' "$TARGET"

for skill_dir in "$ROOT"/skills/manga-*; do
  name="$(basename "$skill_dir")"
  rm -rf "$TARGET/$name"
  cp -R "$skill_dir" "$TARGET/$name"
  printf 'installed %s -> %s\n' "$name" "$TARGET/$name"
done

printf '\ncodex-noval-2-manga skills installed under %s\n' "$TARGET"

if [[ -f "$TARGET/gpt-image-2-skill/scripts/gpt_image_2_skill.cjs" ]]; then
  printf 'found render backend: %s\n' "$TARGET/gpt-image-2-skill"
else
  printf 'warning: render backend not found at %s\n' "$TARGET/gpt-image-2-skill" >&2
  printf 'install gpt-image-2-skill separately, or set MANGA_GPT_IMAGE2_SKILL_ROOT before rendering.\n' >&2
fi
