# Quota Policy

Render one image at a time.

Render one pilot page when the prompt pattern changes. If the pilot passes and the user explicitly asked for multiple pages, a serial render loop is acceptable.

Do not parallelize image requests.

Never render before two-round prompt review passes.

Count every saved image. Also record backend retry events when logs expose them.

Spend repair quota only on hard failures:

- wrong panel count or merged page structure
- wrong character identity
- object continuity failure
- unreadable composition
- severe style drift
- plot-critical text corruption

Do not repair mild ugliness, line-break differences, blank balloons, non-critical SFX variation, or tiny non-plot pseudo-marks on prop surfaces. Do repair pseudo-writing when it competes with dialogue or corrupts evidence objects.
