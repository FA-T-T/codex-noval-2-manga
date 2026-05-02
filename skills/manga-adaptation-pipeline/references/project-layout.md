# Rebuilt Manga Project Layout

The controller expects this layout:

```text
source/raw/
source/manifest.json
script/
design/
design/renders/
prompts/
renders/pages/
qc/
```

`script/` is the source of truth for story logic.

`design/DESIGN.md` is the source of truth for style and reference use.

`design/renders/` stores optional character, scene, and prop design images. Final page renders use character references by default.

`prompts/*-reviewed-render.txt` and `prompts/*-two-round-review.md` are the quota gate.

`renders/quota-ledger.md` records every image output and visible retry.

`qc/` records acceptance and repair decisions.
