# LogoConstruction

How the pipeline mark is drawn, for anyone rebuilding it in a new tool or checking a vendor's reproduction.

- Centre line `M20 86 V24 L50 56 L80 24 V62` on a 100-unit box, stroked at 13 with flat ends; top corners bevelled (miter limit 1.5), the bottom vertex mitred.
- A 10-unit gap, then the 14 × 14 node at (73, 72). N = 14 is the clear-space unit.
- Visible size 73.5 × 66.45 units. H = 66.45 is the unit every lockup ratio uses.
- Favicon drawings thicken the stroke (15 at 32px, 17 at 16px) and the node (16, 18). Don't scale the standard drawing below 24px.

Any reproduction must match the filled outline in Logo › The mark. Compare it against `mark-red.svg` at large size before approving.
