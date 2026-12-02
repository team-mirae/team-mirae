# AppIcon

The red tile with a paper mark is the brand's avatar everywhere: apps, favicons, social profiles, GitHub, Slack.

- `app-icon-red.svg` is the default. Use `app-icon-light.svg` (white tile, red mark, hairline edge) only where the platform background is dark and red would merge with it.
- Tile corners are `radius-icon` (22.9%). The mark box is 75% of the tile, centred.
- At 32px and 16px use `favicon-32.svg` and `favicon-16.svg`. They are separate drawings with heavier strokes, not scaled copies.
- Platforms that crop to a circle keep the mark inside; don't redraw it for circles.
- Export PNGs from the SVGs at the platform's sizes (180px Apple touch, 192 and 512px Android). Never upscale a small PNG.
