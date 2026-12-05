<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logos/lockup-horizontal-on-ink.svg">
    <img src="assets/logos/lockup-horizontal.svg" alt="Mirae Research" width="400">
  </picture>
</p>

<p align="center"><strong>Software for a better tomorrow.</strong></p>

# Mirae Research — Corporate Identity 2027

The official brand guidelines, design tokens and logo files for **미래 리서치 (Mirae Research)**.

[![CI](https://github.com/team-mirae/team-mirae/actions/workflows/ci.yml/badge.svg)](https://github.com/team-mirae/team-mirae/actions/workflows/ci.yml)

## Contents

| Path | What it is |
| --- | --- |
| [`guidelines/00-Overview.md`](guidelines/00-Overview.md) | The idea behind the identity, naming, slogan and voice. Start here. |
| [`guidelines/01-Logo.md`](guidelines/01-Logo.md) | Mark construction, wordmark, lockups, colourways, clear space, minimum sizes, misuse |
| [`guidelines/02-Colour.md`](guidelines/02-Colour.md) | Palette, semantic tokens, proportion and contrast |
| [`guidelines/03-Typography.md`](guidelines/03-Typography.md) | Typefaces, weights and type scale |
| [`guidelines/04-Layout.md`](guidelines/04-Layout.md) | Spacing, grid, corners, iconography and imagery |
| [`guidelines/05-Applications.md`](guidelines/05-Applications.md) | Business cards, email signatures, slides, documents, web and social |
| [`guidelines/06-Interface.md`](guidelines/06-Interface.md) | Web UI and superpos: everything visible (no dropdowns, menus or modals), tooltips on every icon, dark by default, formats |
| [`assets/logos/`](assets/logos/) | Outlined SVG lockups and wordmarks (EN, 국문, 日本語) |
| [`assets/marks/`](assets/marks/) | The pipeline mark on its own |
| [`assets/app-icons/`](assets/app-icons/) | App icons and favicons |
| [`assets/png/`](assets/png/) | PNG renders of every SVG at 128–2048 px |
| [`tokens/tokens.json`](tokens/tokens.json) | Design tokens: colour, type, spacing, radius, logo rules |
| [`components/`](components/) | Self-contained HTML previews of every rule (open in a browser) |

### Logo files at a glance

| Primary | Stacked | App icon |
| --- | --- | --- |
| <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/lockup-horizontal-on-ink.svg"><img src="assets/logos/lockup-horizontal.svg" width="200" alt="Horizontal lockup"></picture> | <picture><source media="(prefers-color-scheme: dark)" srcset="assets/logos/lockup-stacked-on-ink.svg"><img src="assets/logos/lockup-stacked.svg" width="120" alt="Stacked lockup"></picture> | <picture><source media="(prefers-color-scheme: dark)" srcset="assets/app-icons/app-icon-light.svg"><img src="assets/app-icons/app-icon-red.svg" width="64" alt="App icon"></picture> |

Images follow your GitHub theme: in dark mode they switch to the on-ink lockups (red tile, paper wordmark) and the light app icon, as [`guidelines/01-Logo.md`](guidelines/01-Logo.md#colourways) requires.

Korean and Japanese lockups: [`lockup-horizontal-ko.svg`](assets/logos/lockup-horizontal-ko.svg) · [`lockup-horizontal-ja.svg`](assets/logos/lockup-horizontal-ja.svg). These come only in light-ground versions, so they aren't shown inline.

Always use these files as supplied. Do not retype the wordmark, recolour the mark or redraw any part of it. See [`guidelines/01-Logo.md`](guidelines/01-Logo.md#misuse).

### Integrity

Every logo file (SVG and PNG) is pinned in [`assets/SHA256SUMS`](assets/SHA256SUMS). CI ([`scripts/check.sh`](scripts/check.sh)) fails if a logo file is altered, if an unlisted file appears, if an SVG uses a colour outside the brand palette, or if a guideline links to something that does not exist. Changes to the logo files are made only by Mirae Research.

---

## Copyright

**© 2026 Mirae Research (미래 리서치). All rights reserved.**

This repository is public so that the brand can be referenced and reproduced accurately. Being public does **not** make it open source, and it does not place any of its contents in the public domain. No licence is granted except as set out in the Usage Policy below. See [`LICENSE`](LICENSE).

## Usage Policy

*Examples current as of 6 December 2026.*

The Mirae Research name, logos, marks, wordmarks, app icons and these guidelines (together, the **Brand Assets**) may be used only as described here. In this policy, "the Company" means Mirae Research (미래 리서치).

### 1. Referring to the Company — ✅ Permitted

You may use the Brand Assets, unchanged and as supplied, to identify or refer to the Company itself.

Examples:

- A news outlet illustrating an article about Mirae Research with the horizontal lockup.
- A client listing Mirae Research as its software vendor on a "Technology partners" page, using the official logo file.
- A conference programme showing the Mirae Research logo next to a talk given by a Mirae Research engineer.
- A recruiter or job board displaying the app icon beside a Mirae Research job posting.
- A Mirae Research employee using the email signature or slide cover from [`components/`](components/) in their work.

Follow the clear-space, minimum-size and colourway rules in [`guidelines/01-Logo.md`](guidelines/01-Logo.md) whenever you do.

### 2. Modified or derivative works — ❌ Not permitted

You may not alter the Brand Assets or create new works based on them.

Examples:

- Recolouring the mark (for example a blue, gradient or pride-month version), adding shadows or outlines, or stretching or rotating it.
- Combining the pipeline mark with another logo, or using the red node square as a standalone symbol.
- Generating "inspired by" variants of the logo with image-generation tools, or tracing it to make a new one.
- Printing a redrawn or restyled version of the logo on merchandise, stickers or apparel.
- Building a template, theme or design system for another organisation from these tokens and guidelines.
- Retyping the wordmark in a different font or weight, or attaching a slogan, product name or descriptor to the lockup.

### 3. Implying association with an unrelated party — ❌ Not permitted

You may not use the Brand Assets in a way that suggests the Company is connected with, sponsors, endorses, or is part of a person, organisation, product or cause that it is not, in fact, affiliated with.

Examples:

- Placing the logo under "Sponsors" or "Supported by" on an event page when Mirae Research has not agreed to sponsor the event.
- Showing the logo on a product page or pitch deck in a way that implies Mirae Research built, certified or recommends the product, when it did not.
- Claiming to be a "Mirae Research partner", "certified by Mirae Research" or "powered by Mirae Research" without a written agreement.
- Using the Brand Assets on political, religious or advocacy material.
- Using the Mirae Research name or a lookalike logo in a domain name, social media handle, app name or company name.
- Selling merchandise or other products that bear the Brand Assets, such as T-shirts, mugs, stickers or phone cases, without the Company's written consent. This applies even when the logo is used unchanged.

Listing Mirae Research truthfully as a past or current vendor under section 1 is not an implied association, provided the listing is accurate.

### 4. Fair use under Korean copyright law — ✅ Permitted

Nothing in this policy restricts uses permitted by the Copyright Act of the Republic of Korea (저작권법), including quotation of published works for reporting, criticism, education and research (Article 28) and fair use (Article 35-5), within the limits those provisions set.

Examples:

- A design blog reviewing the 2027 identity and showing the logo and short extracts of these guidelines in order to critique them.
- A university lecture or thesis on corporate identity design that reproduces the mark to discuss its construction, with the source credited.
- A news report about the Company's rebrand that shows the old and new logos side by side.
- Search engines and archive services displaying thumbnails of this repository.

Fair use is judged case by case. A use that would otherwise fall under section 2 or 3 does not become permitted merely by calling it fair use. Rights under the Trademark Act (상표법) and the Unfair Competition Prevention Act (부정경쟁방지법) are reserved separately.

### Questions and permissions

For any use not clearly covered above, including co-branding, sponsorship and press kits, ask Mirae Research for written permission before using the Brand Assets. Mirae Research may update this policy at any time; the version in this repository is the current one.

---

<sub>미래 리서치 · 사업자등록번호 726-15-02574</sub>
