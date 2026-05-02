# OpenAI Image Prompt Rules For This Pipeline

Use a skimmable prompt structure. Prefer labeled segments over one long paragraph.

State the intended use first: final black-and-white manga page, direct page render from page script, reference design sheet, or repair pass.

Name each reference by index. State what it controls and what it does not control.

Be specific about medium, material, shot scale, camera angle, layout, pose, gaze, hands, object interactions, lighting in monochrome terms, and placement.

For edits, include a change/preserve contract. Use "change only" and "preserve exactly" language.

Put literal text in quotes. Keep text count low. For plot-critical object surfaces, explicitly say no extra writing, no pseudo-writing, no labels. For unquoted talismans, slips, ledgers, shop papers, and signs, require blank paper, ruled lines, abstract seals, or non-language ink marks.

For black-and-white manga, repeat the monochrome reference rule whenever colored references are used.

Use flags for technical parameters: `--format png --quality high --size 1088x1536`.

Iterate with single-purpose repairs. Do not overload a repair prompt with unrelated improvements.
