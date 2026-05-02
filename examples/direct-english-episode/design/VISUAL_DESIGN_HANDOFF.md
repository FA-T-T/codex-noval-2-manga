# Visual Design Handoff

Project: `一文钱的活路`

Public package: `codex-noval-2-manga`

The current accepted visual direction is `Hard-Line Japanese Monochrome Documentary Manga`. It is a strict black-ink manga style on white page fields. The style is chosen because this episode depends on readable evidence objects and pressured bodies, not decorative cultivation spectacle.

The current accepted character style anchor is `renders/lin-wen-character-sheet-v2-strict-ink.png`. The earlier `renders/lin-wen-character-sheet.png` is useful only as a construction reference. It is not accepted as a style anchor because it introduced gray pencil-like midtones.

The current accepted Zhou-family construction anchor is `renders/zhou-brothers-character-sheet-v3-outline-ink.png`. The earlier `renders/zhou-brothers-character-sheet-v2-strict-ink.png` is useful for extra pose and injury details, but it is not accepted as a style anchor because it reintroduced broad gray clothing tones.

The current accepted mine-space anchor is `renders/mine-mouth-scene-sheet-v2-layout-ink.png`. It should guide page 01 and pages 10-17: mine approach, point-class shed, hoist cage, and side-shed patch counter.

The current accepted prop-continuity anchor is `renders/evidence-props-sheet-v2-outline-ink.png`. It should guide recurring evidence objects across the episode.

All future prompts must include `prompts/STRICT_INK_CARRYOVER.txt` or equivalent strict wording. The critical bans are no color, no gray fill, no gray wash, no pencil shading, no charcoal tone, no screentone fields, no midtone fabric fill, no skin midtone, no soft gradients, no airbrush, and no glossy digital painting.

For this public starter, the accepted production path is direct page rendering from reviewed page prompts and character references. Older internal storyboard notes are historical context only and are not a required stage in this package.

## Optional Next Render Command

```bash
MANGA_IMAGE_PROVIDER=codex MANGA_IMAGE_JSON_EVENTS=1 \
~/.codex/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh \
  images generate \
  --prompt "$(cat prompts/scenes/night-market-paper-shop-scene-sheet.txt)" \
  --out design/renders/night-market-paper-shop-scene-sheet.png \
  --format png \
  --quality high \
  --size 1088x1536
```

## Current Render Count

Six image generations have been used in the visual-design phase so far. Accepted anchors: Lin Wen V2, Zhou brothers V3, mine mouth V2, and evidence props V2. Construction-only references: Lin Wen V1 and Zhou brothers V2.

Page 01 test has now been produced under `pages/page-01/`. It used two additional page-render generations: one raw page and one targeted Zhou Dahe identity repair. The accepted lettered test page is `pages/page-01/lettered/page-01-lettered.png`.
