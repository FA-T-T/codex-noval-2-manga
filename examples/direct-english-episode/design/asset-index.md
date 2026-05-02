# Visual Asset Index

This design layer belongs to `一文钱的活路`, the 30-page first episode adapted from chapters 008-010 with compressed context from chapters 001-007.

The visual priority is not to make isolated pretty illustrations. The priority is to lock a stable manga language for investigation under pressure, then make every later prompt and render reuse the same silhouettes, props, and spatial anchors.

## Canonical Files

`DESIGN.md` is the style contract. All page prompts must read it first.

`characters/lin-wen.md` is the protagonist construction reference.

`characters/zhou-xiaoman.md` and `characters/zhou-dahe.md` lock the family pressure pair at the center of the mine accident.

`characters/system-cast.md` covers Wang Jiaotou, Old Hu, Feng Po, Lu Qi, Aque, Zhao servant, Zhao men, and Zhou mother.

`scenes/night-market-paper-shop.md` covers the night-market sale and the paper-horse shop record chain.

`scenes/mine-mouth-wound-shed.md` covers the cold open, point-class shed, mine accident, cleanup, and wound shed.

`scenes/canal-zhou-house-zhao-gate.md` covers the canal clue, evidence table, invitation scene, and final gate direction.

`props/evidence-chain.md` locks the repeated objects that carry the story.

## Quota-Aware Render Order

The first actual image should be a Lin Wen character sheet. If it fails the style gate, do not render more pages.

The second actual image should be a Zhou brothers character sheet, because pages 01 and 09-19 depend on their contrast.

The third actual image should be either the mine-mouth scene sheet or the evidence-props sheet. The mine sheet tests environment discipline. The prop sheet tests whether the image model can keep small objects crisp without fake text.

Night-market and paper-shop scene sheets should wait until the first three assets prove the style is stable. They are visually tempting but easier to overfill, so they are not the first quota spend.

## Accepted Render Anchors

`renders/lin-wen-character-sheet-v2-strict-ink.png` is the accepted Lin Wen style and construction anchor.

`renders/zhou-brothers-character-sheet-v3-outline-ink.png` is the accepted Zhou-family construction anchor.

`renders/mine-mouth-scene-sheet-v2-layout-ink.png` is the accepted mine-space layout anchor.

`renders/evidence-props-sheet-v2-outline-ink.png` is the accepted prop-continuity anchor.

`renders/lin-wen-character-sheet.png` and `renders/zhou-brothers-character-sheet-v2-strict-ink.png` are construction-only references. They should not be used as style anchors because both contain more gray tonal rendering than the current style lock allows.
