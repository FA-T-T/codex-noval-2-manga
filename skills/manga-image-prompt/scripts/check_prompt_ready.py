#!/usr/bin/env python3
"""Check that a page prompt has the minimum gate files before rendering."""

from __future__ import annotations

import argparse
from pathlib import Path


REQUIRED_PROMPT_PHRASES = [
    "Reference images",
    "Story function",
    "Text policy",
    "Change / preserve",
    "1088x1536",
    "quality high",
]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("project_root", type=Path)
    parser.add_argument("page")
    args = parser.parse_args()
    root = args.project_root.expanduser().resolve()
    page = str(args.page).zfill(2)
    prompt = root / "prompts" / f"page-{page}-reviewed-render.txt"
    review = root / "prompts" / f"page-{page}-two-round-review.md"
    missing = [p for p in [prompt, review, root / "design" / "DESIGN.md"] if not p.exists()]
    if missing:
        for path in missing:
            print(f"missing: {path}")
        return 1
    text = prompt.read_text(encoding="utf-8")
    failures = [phrase for phrase in REQUIRED_PROMPT_PHRASES if phrase not in text]
    review_text = review.read_text(encoding="utf-8").lower()
    if review_text.count("verdict: pass") < 2:
        failures.append("two review verdicts pass")
    lower_text = text.lower()
    stale_board_markers = [
        "board png",
        "page board",
        "boards/",
        "page-xx-board",
        "deterministic board",
    ]
    if any(marker in lower_text for marker in stale_board_markers):
        failures.append("prompt still depends on board files")
    if failures:
        for item in failures:
            print(f"failed gate: {item}")
        return 1
    print(f"page {page} prompt gate passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
