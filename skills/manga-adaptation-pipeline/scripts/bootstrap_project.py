#!/usr/bin/env python3
"""Create the rebuilt manga project skeleton."""

from __future__ import annotations

import argparse
import json
from datetime import datetime
from pathlib import Path


DIRS = [
    "source/raw",
    "script",
    "design/characters",
    "design/scenes",
    "design/props",
    "design/renders",
    "prompts",
    "renders/pages",
    "qc",
]


def design_text(project_name: str, preset: str) -> str:
    return f"""# DESIGN.md

Project: {project_name}

Chosen preset: {preset}

Color mode: black-and-white manga.

Reference rule:

All colored references are construction references only. Ignore hue, saturation, palette, colored light, colored gradients, and beauty-render cues. Preserve identity, silhouette, age, body mass, face construction, costume layers, prop geometry, material wear, damage state, and spatial structure.

Direct-page reference rule:

Final page renders use character references by default. Scene sheets and prop sheets are design memory, not default render references. If a scene or prop reference is passed, state exactly what it controls and repeat that it must not control color, lighting, texture rendering mode, lettering, or page layout.

Text rule:

All generated page text must be explicitly quoted in the page prompt. Unquoted talismans, slips, ledgers, shop papers, labels, and signs must be blank, ruled, abstract seals, or non-language ink marks. No pseudo-writing.

Active style lock:

Pure black-and-white Japanese manga ink drawing on a clean white page field. Heavy expressive black linework, visible hand-drawn ink pressure, sharp contour lines, sparse solid black masses, parallel hatching and crosshatching only, crisp white negative space, practical grounded bodies, specific tired faces, worn cloth, paper fibers, mud, dust, rope, stone, and wood grain rendered with lines. Colored references are identity and construction only; ignore all hue, saturation, palette, colored light, glow, and digital beauty cues. No color, no gray wash, no soft gradients, no airbrush, no glossy digital painting, no photoreal texture, no 3D lighting, no vector-clean line, no cute chibi proportions, no decorative fake text, no watermark, no logo.

Strict ink addendum:

Pure black ink strokes on white paper only. Clothing and skin stay white except for black contour lines, seams, scratches, dirt marks, visible hatching strokes, and sparse solid blacks. No gray fill, no pencil shading, no charcoal tone, no screentone fields, no midtone fabric fill, no skin midtone, no smudge.

Line:

Hatching:

Black mass:

Faces:

Bodies:

Clothing:

Props:

Environment:

Effects:

Lettering:

Panel gutters:
"""


def quota_ledger() -> str:
    now = datetime.now().strftime("%Y-%m-%d %H:%M")
    return f"""# Render Quota Ledger

Policy start: {now}

Rule: count every saved image output. Also record visible backend retry events in the action column.

Daily budget:

| Time | Page | Action | Output path | Images used | Cumulative |
| --- | --- | --- | --- | ---: | ---: |
"""


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("project_root", type=Path)
    parser.add_argument("--project-name", default=None)
    parser.add_argument("--preset", default="Gekiga Rain Noir")
    parser.add_argument("--force-design", action="store_true")
    args = parser.parse_args()

    root = args.project_root.expanduser().resolve()
    project_name = args.project_name or root.name
    for rel in DIRS:
        (root / rel).mkdir(parents=True, exist_ok=True)

    manifest = root / "source" / "manifest.json"
    if not manifest.exists():
        manifest.write_text(json.dumps({"files": []}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    design = root / "design" / "DESIGN.md"
    if args.force_design or not design.exists():
        design.write_text(design_text(project_name, args.preset), encoding="utf-8")

    ledger = root / "renders" / "quota-ledger.md"
    if not ledger.exists():
        ledger.write_text(quota_ledger(), encoding="utf-8")

    print(root)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
