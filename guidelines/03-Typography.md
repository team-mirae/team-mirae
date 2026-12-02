# Typography

Four free families from Google Fonts. Space Grotesk carries the brand in Latin; the Noto families match it in Korean and Japanese; Space Mono, from the same design lineage as Space Grotesk, sets code.

| Family | Token | Weights to load | Use |
| --- | --- | --- | --- |
| Space Grotesk | `sans` | 300, 400, 500, 700 | Latin headings, body, labels, the wordmark |
| Noto Sans KR | `ko` | 300, 400, 800 | Korean |
| Noto Sans JP | `ja` | 300, 400, 800 | Japanese |
| Space Mono | `mono` | 400, 700 | Code, commands, identifiers |

The `sans` stack falls back to Noto Sans KR and JP, so mixed Latin–Korean text needs no font switching: Latin glyphs come from Space Grotesk and Hangul from Noto.

## Scale

| Style | Size / line | Weight | Use |
| --- | --- | --- | --- |
| `display` | 56 / 60 | 700 | One hero line per page or slide |
| `heading-1` | 40 / 48 | 700 | Page and section titles |
| `heading-2` | 28 / 36 | 700 | Sub-sections |
| `heading-3` | 20 / 28 | 500 | Card titles |
| `body` | 16 / 26 | 400 | Running text |
| `body-small` | 14 / 22 | 400 | Secondary copy, tables |
| `label` | 12 / 16 | 500, +0.08em, uppercase | Eyebrows, captions |
| `ko-heading` | 28 / 38 | 800 | Korean headings |
| `ko-body` | 16 / 28 | 400 | Korean text |
| `ja-heading` | 28 / 40 | 800 | Japanese headings |
| `ja-body` | 16 / 28 | 400 | Japanese text |
| `code` | 14 / 22 | 400 | Code on `surface-sunken` |

## Weight contrast

The wordmark sets one word bold and the next light. Headlines may borrow the move:

- **Deployed** on your hardware, at a word break, bold first.
- Once per view: one display line or one cover title.
- Bold 700 against Light 300 only. Never 500 against 400; the contrast has to be obvious.
- Never in body text, buttons or navigation.

## Setting Korean and Japanese

- Korean: `word-break: keep-all` so lines break between words, not inside them. Line height 1.75 for body.
- Japanese: default line breaking, line height 1.75, no letter-spacing on body text.
- Headings in Korean and Japanese use 800, matching the bold half of the wordmark. Don't use 700 Latin weights to fake it.
- Latin terms inside Korean or Japanese text (DevOps, Kubernetes) stay in their own spelling, unspaced from particles as usual.

## Details

- **Numbers:** turn on tabular figures (`font-feature-settings: "tnum"`) in tables, prices and timelines.
- **Labels:** the `label` style is the only uppercase text besides the wordmark. Sentences are sentence case.
- **Measure:** 60–75 characters for Latin body, 35–45 characters for Korean and Japanese.
- **Emphasis:** weight 500 or 700 for emphasis; no italics (Space Grotesk has none). Never underline anything but links.
