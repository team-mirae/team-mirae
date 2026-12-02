# Logo

The logo is the pipeline mark plus the bold/light wordmark. Always use the outlined files under Assets; every rule below is already built into them.

## The mark

Drawn on a 100 × 100 unit box. Engineers can rebuild it exactly from these numbers.

| Part | Value |
| --- | --- |
| Centre line | `M20 86 V24 L50 56 L80 24 V62` |
| Stroke | 13 units, flat (butt) ends |
| Top corners | Bevelled (miter limit 1.5) |
| Bottom vertex | Sharp miter (ratio 1.46) |
| Gap | 10 units, from the right stem's end (y 62) to the node (y 72) |
| Node | 14 × 14 square at (73, 72): **N = 14** |
| Visible size | 73.5 × 66.45 units: **H = 66.45** |

Outline as a filled path (what the SVG files contain):

```
M13.5 86 L13.5 24 L24.74 19.55 L50 46.5 L75.26 19.55 L86.5 24 L86.5 62 L73.5 62
L73.5 40.44 L50 65.5 L26.5 40.44 L26.5 86 Z  M73 72 H87 V86 H73 Z
```

The node is one unit wider than the stroke (14 vs 13) on purpose: at equal width it reads as a cut-off line rather than a separate square.

## The wordmark

| Script | Bold part | Light part | Tracking | Gap |
| --- | --- | --- | --- | --- |
| Latin | MIRAE — Space Grotesk 700 | RESEARCH — Space Grotesk 300 | +0.02em | 0.26em |
| Korean | 미래 — Noto Sans KR 800 | 리서치 — Noto Sans KR 300 | −0.02em | 0.22em |
| Japanese | ミレ — Noto Sans JP 800 | リサーチ — Noto Sans JP 300 | −0.02em | none |

- The gap is a measured space, not a space character.
- Latin is always uppercase.
- No full stop, no red square and no descriptor attached to the wordmark.

## Lockups

H is the visible height of the mark in every rule below.

| Lockup | File | Construction | Use |
| --- | --- | --- | --- |
| Horizontal (primary) | `lockup-horizontal.svg` | Cap height 3/8 H, caps centred on the mark, gap 1/2 H | Default everywhere |
| Stacked | `lockup-stacked.svg` | Cap height 1/4 H, 1/2 H from mark baseline to cap line, centred | Square and portrait formats |
| 국문 horizontal | `lockup-horizontal-ko.svg` | Hangul body 9/16 H, centred, gap 1/2 H | Korean-language material |
| 日本語 horizontal | `lockup-horizontal-ja.svg` | Kana body 9/16 H, centred, gap 1/2 H | Japanese-language material |
| On ink | `lockup-horizontal-on-ink.svg`, `lockup-stacked-on-ink.svg` | Red tile (4/3 of the mark box, 3% corners) + paper wordmark, gap 3/8 H, clear space included | Dark grounds |

Use the Korean lockup when the material's language is Korean, not as a second logo beside the English one. When both names must appear, set the English lockup and add 미래 리서치 as text in `ko-heading`.

## Colourways

1. **Primary:** red mark + ink wordmark on paper, white or stone.
2. **Reverse:** red tile with a paper mark + paper wordmark on ink, or on a dark photo.
3. **One-colour ink:** `lockup-horizontal-ink.svg` for single-colour print, stamps, engraving and fax.
4. **One-colour white:** `lockup-horizontal-white.svg` on photography or busy grounds where a tile can't sit.

Never put the red mark straight on ink: red on ink is 2.1:1 and the mark disappears. Use the tile. Never set the ink wordmark on red.

## Clear space and minimum size

- **Clear space:** 2N on every side, where N is the node square (`logo-clear-space`). Nothing enters it: no text, edges, folds or other logos.
- **Mark:** at least 24px tall on screen (`logo-min-mark-screen`) and 5mm in print. Below 24px, use the favicon drawings.
- **Horizontal lockup:** at least 160px wide on screen (`logo-min-horizontal-screen`) and 30mm in print.
- **Stacked lockup:** at least 96px wide on screen and 22mm in print.

## App icon and favicon

- **App icon:** a 96-unit tile with 22-unit corners (`radius-icon`) and the mark box at 72 units, centred. Red tile with a paper mark by default; white tile with a red mark where the platform background is dark.
- **Favicons:** separate drawings, not scaled copies. At 32px the stroke is 15 and the node 16; at 16px the stroke is 17 and the node 18. The thicker strokes keep the gap and node legible.

## Misuse

Don't:

- stretch, squash, rotate, skew or outline the logo
- recolour it, or add gradients, shadows, glows or textures
- put the red mark directly on ink or on mid-tone photos
- retype the wordmark, change its weights, letter-space it or close the gap
- add the full stop or any other mark to the wordmark (that was candidate 1-C)
- round the corners of the mark, or swap the node square for a dot
- separate the node from the M and use it as a separate logo
- place the logo inside a shape other than the red tile or the app-icon tile
