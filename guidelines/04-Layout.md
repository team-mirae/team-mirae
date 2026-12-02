# Layout & iconography

## Spacing

A 4px base. Use the tokens, not in-between values.

| Token | Value | Typical use |
| --- | --- | --- |
| `space-1` | 4px | Icon to label |
| `space-2` | 8px | Label to value, caption gap |
| `space-3` | 12px | Inline groups |
| `space-4` | 16px | Mobile card padding, mobile gutter |
| `space-6` | 24px | Card padding, desktop gutter |
| `space-8` | 32px | Panel padding |
| `space-12` | 48px | Between page sections |
| `space-16` | 64px | Page and slide margins |
| `space-24` | 96px | Long-page section breaks |

## Grid

- **Desktop (1280px):** 12 columns, `space-6` gutters, `space-16` margins.
- **Tablet:** 8 columns, `space-6` gutters, `space-8` margins.
- **Mobile:** 4 columns, `space-4` gutters, `space-4` margins.
- **Slides (1920 × 1080):** 12 columns, 32px gutters, 96px margins; the logo sits top-left at the margin.
- **A4 documents:** 20mm margins, 12 columns, 5mm gutters.

The logo always aligns to the grid's left edge at its visible edge (the mark's left stem), not at its clear-space boundary.

## Corners, lines, depth

- `radius-none` for blocks, bands, images and rules. `radius-xs` (2px) for panels and cards. `radius-sm` (4px) for inputs, buttons and the red tile in lockups. `radius-icon` for app icons only.
- Divide with 1px `line` hairlines. No shadows; raise with `surface-raised`, recess with `surface-sunken`.
- No gradients, glows, glass or blur effects.

## The node as a layout device

A small red square, set apart by a gap, can end a horizontal rule, mark the current step in a sequence, or bullet a list of deliverables. Size it to the text: about 0.3em next to body copy. Use at most one per view in red; repeated nodes in a list use `text`.

## Iconography

- 24px grid, 2px stroke, square caps, mitred joins, no fills.
- Sizes: 16, 20, 24px. Keep the stroke at 2px at every size; don't scale a 24px icon down.
- Colour: `text` or `text-muted`. `brand` only for the one active or selected icon. On a red fill, `on-brand`.
- Library: Lucide is acceptable with `stroke-linecap: square` and `stroke-linejoin: miter`. Never mix icon sets on one surface.
- Never use emoji in brand material.

## Imagery

- Real places and real work: server rooms, client offices, terminals and people at their desks. No stock handshakes, glowing brains or abstract "AI" renders.
- Neutral, slightly cool colour grade so the red stays the only saturated colour in the frame.
- Crop square-cornered. No rounded photo frames and no duotones in red.
- Screenshots of real software go on `surface-sunken` with a 1px `line` border, never in fake device frames.
