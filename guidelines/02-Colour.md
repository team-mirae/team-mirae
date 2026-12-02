# Colour

One red, two neutrals and a short gray ramp. The red is the brand's whole colour story. Nothing competes with it.

## Palette

| Token | Name | HEX | RGB | Role |
| --- | --- | --- | --- | --- |
| `mirae-red` | Mirae Red | `#9F0000` | 159 0 0 | Mark, red tile, single accent |
| `ink` | Ink | `#15171A` | 21 23 26 | Wordmark, text, dark ground |
| `paper` | Paper | `#F6F5F2` | 246 245 242 | Light ground, reverse logo |
| `stone` | Stone | `#E6E5E1` | 230 229 225 | Secondary light ground |
| `white` | White | `#FFFFFF` | 255 255 255 | App-icon tile, print stock |
| `gray-600` | Gray 600 | `#4B4D50` | 75 77 80 | Secondary text on light |
| `gray-500` | Gray 500 | `#6B6D70` | 107 109 112 | Captions on paper and white |
| `gray-300` | Gray 300 | `#A3A6AA` | 163 166 170 | Captions on ink |
| `gray-200` | Gray 200 | `#C9CBCE` | 201 203 206 | Secondary text on ink |
| `carbon` | Carbon | `#1F2125` | 31 33 37 | Raised dark surface |
| `night` | Night | `#0E0F11` | 14 15 17 | Sunken dark surface |

CMYK and Pantone references are not set yet. Get a drawdown from the printer matched to `#9F0000` and `#15171A`, approve it on press, and record the values here. Don't use an automatic RGB-to-CMYK conversion for the red: it prints too brown.

## Semantic tokens

Build layouts with these so they work in both themes.

| Token | Light | Dark | For |
| --- | --- | --- | --- |
| `surface` | paper | ink | Page ground |
| `surface-raised` | white | carbon | Cards, panels |
| `surface-sunken` | stone | night | Bands, wells, code |
| `text` | ink | paper | Headings, body |
| `text-muted` | gray-600 | gray-200 | Secondary text |
| `text-subtle` | gray-500 | gray-300 | Captions, labels |
| `line` | #D2D1CC | #2E3136 | Hairlines only |
| `brand` | mirae-red | mirae-red | Accent; a fill only in dark |
| `on-brand` | paper | paper | Content on red |

## Proportion

Roughly 60% paper or ink ground, 30% text and neutrals, and at most 10% red. A page whose only red is the logo is correct. A full red tile (a slide divider, a card back, the app icon) is the one place red covers a whole area, and then everything on it is `on-brand`.

## Contrast

Measured ratios (WCAG 2.x). Body text needs 4.5:1; text at 24px and above, and icons, need 3:1.

| Pair | Ratio | Verdict |
| --- | --- | --- |
| ink on paper | 16.5:1 | Text |
| ink on stone | 14.3:1 | Text |
| red on white | 8.5:1 | Text |
| red on paper | 7.8:1 | Text |
| paper on red | 7.8:1 | Text, mark on tile |
| gray-600 on paper | 7.8:1 | Secondary text |
| red on stone | 6.7:1 | Text |
| gray-500 on paper | 4.8:1 | Captions |
| gray-500 on stone | 4.1:1 | **Fails.** Use gray-600 on stone |
| paper on ink | 16.5:1 | Text |
| gray-200 on ink | 11.1:1 | Secondary text |
| gray-300 on ink | 7.4:1 | Captions |
| red on ink | 2.1:1 | **Fails.** Red is a fill on dark, never a figure |
| ink on red | 2.1:1 | **Fails.** Never ink on red |
| line on paper | 1.4:1 | Decorative only |

## Rules

- Red never carries meaning alone. A red node beside a step says "delivered" only next to a label that says it too.
- No tints of red (no 10% or 20% pinks) and no second accent hue. When a chart needs categories, use ink, the grays and one red series.
- On photography, place the logo on a red tile, or use the one-colour white lockup on a dark area of the image.
