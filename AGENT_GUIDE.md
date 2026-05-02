# AGENT_GUIDE.md

This file is for AI agents operating this repository. Human readers should start with `README.md`.

## Repository Identity

Project name: `codex-noval-2-manga`.

Purpose: install and operate a Codex skill bundle that turns prose fiction into direct-render manga production packets. The main path is script adaptation, visual design, Image 2 / GPT Image 2 page prompts, pilot render, sequential page rendering, and QC. Do not reintroduce storyboard PNGs as a required stage unless the user explicitly asks for that variant.

License: Apache-2.0. Preserve `LICENSE` and `NOTICE` in downstream copies. The examples are declared as Codex-generated demonstration material with no third-party copyrighted designs.

## Install

From the repository root:

```bash
./install.sh
```

Default target:

```bash
${CODEX_HOME:-$HOME/.codex}/skills/
```

Expected installed skills:

```text
manga-adaptation-pipeline
manga-script-adaptation
manga-visual-design
manga-image-prompt
```

Check install:

```bash
./scripts/check_install.sh
```

If `CODEX_HOME` is custom, use:

```bash
CODEX_HOME=/path/to/codex-home ./install.sh
CODEX_HOME=/path/to/codex-home ./scripts/check_install.sh
```

## Required Render Backend

Rendering requires `gpt-image-2-skill`.

Default backend path:

```bash
~/.codex/skills/gpt-image-2-skill/scripts/gpt_image_2_skill.cjs
```

Custom backend root:

```bash
export MANGA_GPT_IMAGE2_SKILL_ROOT=/path/to/gpt-image-2-skill
```

Default provider:

```bash
export MANGA_IMAGE_PROVIDER=codex
```

OpenAI API provider:

```bash
export OPENAI_API_KEY=...
export MANGA_IMAGE_PROVIDER=openai
```

## Start A New Manga Project

Create project skeleton:

```bash
python3 ~/.codex/skills/manga-adaptation-pipeline/scripts/bootstrap_project.py ./my-manga-project --project-name my-manga-project
```

Put source prose here:

```text
my-manga-project/source/raw/
```

Build manifest:

```bash
python3 ~/.codex/skills/manga-adaptation-pipeline/scripts/build_source_manifest.py ./my-manga-project
```

Open Codex in the project root:

```bash
cd ./my-manga-project
codex
```

Use this first instruction:

```text
使用 $manga-adaptation-pipeline 读取 source/raw，改编成一话 30 页黑白漫画。走 direct page render 路线：先写 page script，再建立 DESIGN.md 和人物参考，再生成英文对白页面 prompt。不要生成分镜草稿。先只渲染一页试跑。
```

## Required Production Order

Use this order unless the user explicitly changes it:

```text
source/raw
source/manifest.json
script/source-diagnostic.md
script/adaptation-treatment.md
script/beat-sheet.md
script/page-script.md
script/cut-merge-ledger.md
design/DESIGN.md
design/characters/
prompts/page-XX-reviewed-render.txt
prompts/page-XX-two-round-review.md
renders/pages/page-XX.png
renders/quota-ledger.md
qc/page-XX-qc.md
```

Do not render before page script, design contract, reviewed prompt, and reference policy exist.

## Render One Example Page

After install, from this repository root:

```bash
./scripts/render_example_page.sh 02
```

Useful pages:

```bash
./scripts/render_example_page.sh 06
./scripts/render_example_page.sh 11
```

Expected output:

```text
examples/direct-english-episode/renders/regenerated-page-XX.png
```

## Render A Project Page

Use the wrapper:

```bash
MANGA_IMAGE_PROVIDER=codex \
MANGA_IMAGE_JSON_EVENTS=1 \
~/.codex/skills/manga-adaptation-pipeline/scripts/render_with_gpt_image2.sh images edit \
  --prompt "$(cat prompts/page-02-reviewed-render.txt)" \
  --ref-image design/renders/lin-wen-character-sheet.png \
  --out renders/pages/page-02.png \
  --format png \
  --quality high \
  --size 1088x1536
```

Never parallelize page renders. Render one pilot page after a prompt-pattern change. Continue serially only after QC passes.

## Quality Gates

A page is not done because it looks attractive. It is done only when the page script, `DESIGN.md`, reviewed prompt, rendered page, quota ledger, and QC note agree on the same story function.

Hard failures that justify repair:

```text
wrong character identity
wrong story beat
broken panel readability
major style drift
plot-critical object error
plot-critical text corruption
unreadable page composition
```

Soft failures that usually do not justify spending a repair render immediately:

```text
minor balloon wrapping difference
slightly awkward non-critical pose
small pseudo-text on non-critical blank props
minor background simplification
non-critical panel count variation
```

## Common Failures

If Codex cannot find the skills, rerun:

```bash
./install.sh
./scripts/check_install.sh
```

If the backend is missing, install `gpt-image-2-skill` separately or set:

```bash
export MANGA_GPT_IMAGE2_SKILL_ROOT=/path/to/gpt-image-2-skill
```

If the App does not refresh skills, start a new session or restart Codex App.

If generated pages contain fake text, tighten the prompt text policy. Require exact short English only in balloons. Require all unquoted labels, signs, talismans, ledgers, papers, and tags to be blank, ruled, or abstract non-language marks.

If generated pages turn gray or painterly, repeat the black-and-white style lock in the page prompt. State no color, no gray wash, no gradients, no screentone fields, no pencil shading, no charcoal, no digital painting, and no glossy rendering.
