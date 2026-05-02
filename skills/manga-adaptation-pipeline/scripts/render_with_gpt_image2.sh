#!/usr/bin/env bash
set -euo pipefail

CODEX_HOME_DEFAULT="${CODEX_HOME:-$HOME/.codex}"
DEFAULT_GPT_IMAGE2_ROOT="$CODEX_HOME_DEFAULT/skills/gpt-image-2-skill"
SKILL_ROOT="${MANGA_GPT_IMAGE2_SKILL_ROOT:-$DEFAULT_GPT_IMAGE2_ROOT}"
NODE_BIN="${MANGA_GPT_IMAGE2_NODE_BIN:-node}"
PROVIDER="${MANGA_IMAGE_PROVIDER:-codex}"
JSON_EVENTS="${MANGA_IMAGE_JSON_EVENTS:-1}"

if [[ ! -f "$SKILL_ROOT/scripts/gpt_image_2_skill.cjs" ]]; then
  printf 'gpt-image-2-skill runtime not found at %s\n' "$SKILL_ROOT/scripts/gpt_image_2_skill.cjs" >&2
  printf 'Install it as a Codex skill, or set MANGA_GPT_IMAGE2_SKILL_ROOT to its skill directory.\n' >&2
  exit 1
fi

ARGS=(--json --provider "$PROVIDER")
if [[ "$JSON_EVENTS" == "1" ]]; then
  ARGS+=(--json-events)
fi

exec "$NODE_BIN" "$SKILL_ROOT/scripts/gpt_image_2_skill.cjs" "${ARGS[@]}" "$@"
