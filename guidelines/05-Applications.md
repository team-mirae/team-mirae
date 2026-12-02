# Applications

Specs for the first things the identity goes on. Previews of each are in Components. Text in [brackets] is a placeholder.

## Business card

- Size: 90 × 50mm (the Korean standard), 3mm bleed.
- Front: paper or uncoated white. Horizontal lockup top-left at 32mm wide, inside 5mm margins. Name in `heading-3` weight 700, title in `body-small` `text-muted`. Contact lines in `body-small`, bottom-left. Korean name above the Latin name on the Korean side.
- Back: full red, paper mark centred at 16mm tall. Nothing else.
- Two-sided bilingual cards put Korean on the front.

## Email signature

```
[Name]  [이름]
[Title]
Mirae Research · 미래 리서치
[email] · [phone]
```

- Live text, not an image, so it reads in dark-mode mail clients. Name in bold, everything else regular.
- Optional: the horizontal lockup as an image at 160px wide (the screen minimum), above a 1px rule.
- No quotes, banners or extra colours.

## Slides

- 16:9 at 1920 × 1080. Paper ground by default; ink ground for section dividers, with the red tile lockup.
- Horizontal lockup top-left, 220px wide, inside the 96px margin, on the cover and closing slide only. Inner slides carry the mark alone at 32px, bottom-right.
- Cover: `display` title with the bold/light split, subtitle in `heading-3` `text-muted`, date and confidentiality line in `label`.
- One idea per slide. Red appears once: a node, a highlighted figure or a single bar.

## Documents and invoices

- A4, 20mm margins. Horizontal lockup top-left at 40mm wide.
- Footer: legal name and registration number in `label` `text-subtle`: 미래 리서치 · 사업자등록번호 726-15-02574.
- Tables: hairline rows, tabular figures, totals in weight 700. No zebra striping in red.

## Web and product

- Header: horizontal lockup at 160–200px wide, left-aligned to the grid. Navigation in `body-small` weight 500.
- Favicon: `favicon-32.svg` and `favicon-16.svg`. Apple touch icon: `app-icon-red.svg` exported at 180px.
- Dark mode follows the semantic tokens. The logo switches to the on-ink lockup.

## Social and avatars

- Profile image: `app-icon-red.svg` (red tile, paper mark), cropped square or circle by the platform. Don't put the full lockup in an avatar.
- GitHub organisation, Slack workspace and package registries use the same red tile.
- Cover images: ink or paper ground, horizontal lockup at the left margin, nothing behind it.
