#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
PAGE="${1:-02}"
PAGE="$(printf '%02d' "$((10#$PAGE))")"

EXAMPLE="$ROOT/examples/direct-english-episode"
COMMON="$EXAMPLE/prompts/common-direct-english-template.txt"
PAGE_PROMPT="$EXAMPLE/prompts/page-$PAGE.txt"

if [[ ! -f "$PAGE_PROMPT" ]]; then
  printf 'missing page prompt: %s\n' "$PAGE_PROMPT" >&2
  exit 1
fi

WRAPPER="$CODEX_HOME/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh"
if [[ ! -x "$WRAPPER" ]]; then
  WRAPPER="$ROOT/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh"
fi

lin="$EXAMPLE/character-references/lin-wen-character-sheet-v2-strict-ink.png"
zhou="$EXAMPLE/character-references/zhou-brothers-character-sheet-v3-outline-ink.png"
dahe="$EXAMPLE/character-references/zhou-dahe-adult-reference-crop.png"

refs=(--ref-image "$lin")
case "$PAGE" in
  06|07|08|09|10)
    refs=(--ref-image "$lin" --ref-image "$zhou")
    ;;
  11)
    refs=(--ref-image "$lin" --ref-image "$zhou" --ref-image "$dahe")
    ;;
esac

prompt="$(printf '%s\n\n%s\n' "$(cat "$COMMON")" "$(cat "$PAGE_PROMPT")")"
out="${OUT:-$EXAMPLE/renders/regenerated-page-$PAGE.png}"

MANGA_IMAGE_PROVIDER="${MANGA_IMAGE_PROVIDER:-codex}" \
MANGA_IMAGE_JSON_EVENTS="${MANGA_IMAGE_JSON_EVENTS:-1}" \
"$WRAPPER" images edit \
  --prompt "$prompt" \
  "${refs[@]}" \
  --out "$out" \
  --format png \
  --quality high \
  --size 1088x1536

printf 'saved %s\n' "$out"
