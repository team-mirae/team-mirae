# PNG renders

Raster copies of every SVG in [`logos/`](../logos/), [`marks/`](../marks/) and [`app-icons/`](../app-icons/), for tools that can't take SVG. Prefer the SVG masters wherever they work.

Each file is named `<svg-name>-<px>.png`, where `<px>` is the longest edge in pixels:

| Tier | Longest edge | Typical use |
| --- | --- | --- |
| Small | 128 px | Chat avatars, small UI, inline docs |
| Medium | 512 px | Web pages, slides, email |
| Large | 1024 px | High-DPI screens, social cards |
| Extra large | 2048 px | Print proofs, large displays |

Favicons are hinted for their native size, so they come at 1×, 2×, 4× and 8× instead (`favicon-16` → 16, 32, 64, 128; `favicon-32` → 32, 64, 128, 256).

All files are 8-bit sRGB with alpha; transparent SVGs stay transparent. Brand inks render exactly (e.g. red `#9F0000`, ink `#15171A`), with anti-aliasing only at edges.

Every PNG is pinned in [`../SHA256SUMS`](../SHA256SUMS). They are generated, not drawn: to regenerate after an approved SVG change, run `swift scripts/render-png.swift` on macOS from the repo root, then update the hashes.
