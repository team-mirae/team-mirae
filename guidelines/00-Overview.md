# Mirae Research

Corporate identity 2027 for **미래 리서치 (Mirae Research)**: a Korean software company that builds software tailored to each client, deploys it fast on-premises or in the cloud, and includes the initial deployment and training for the client's DevOps team in every engagement.

This system is built from logo candidate **1-C-REV2** (the sharp pipeline mark with a bold/light wordmark). The brand red `#9F0000` carries over from the previous identity; everything else is new.

## The idea

The mark is a pipeline drawn as one **M**: a single line from commit to production. Just before the end the line breaks, and the last step is a separate red square: the **node**. That gap is the handover, the moment the system becomes the client's. The bevelled top corners and sharp vertex read as engineering; the node is the shipped product.

The wordmark repeats the idea in type: **MIRAE** in bold, **RESEARCH** in light. Two weights, one name: what we build, and what the client runs.

## Using this system

People and agents start here, then open the section they need.

- **Logo files.** Use the outlined SVGs under Assets: `Logos`, `Marks`, `App icons`. Never retype the wordmark; the files are the logo.
- **Colours.** Use semantic tokens (`surface`, `surface-raised`, `surface-sunken`, `text`, `text-muted`, `text-subtle`, `line`, `brand`, `on-brand`) so layouts work in light and dark. The raw palette (`mirae-red`, `ink`, `paper`, `stone`, the grays) is for logo artwork and print.
- **Type.** `Space Grotesk` for Latin, `Noto Sans KR` for Korean, `Noto Sans JP` for Japanese, `Space Mono` for code. All four are free on Google Fonts; load the weights listed in Typography.
- **Spacing and corners.** 4px base (`space-1` … `space-24`). Corners are square (`radius-none`) unless a token says otherwise.
- **Logo rules as values.** `logo-clear-space`, `logo-min-*` tokens.

Sections: **Logo** · **Colour** · **Typography** · **Layout & iconography** · **Applications** · **Interface**. Live examples of every rule are in Components.

## Essentials

| | |
| --- | --- |
| Primary colour | Mirae Red `#9F0000` — `mirae-red` |
| Neutrals | Ink `#15171A`, Paper `#F6F5F2`, Stone `#E6E5E1` |
| Logo | Pipeline mark + MIRAE (Bold 700) RESEARCH (Light 300), Space Grotesk |
| Korean / Japanese | 미래 리서치 · ミレリサーチ, same bold/light split |
| Slogan | Software for a better tomorrow. |
| Typefaces | Space Grotesk · Noto Sans KR · Noto Sans JP · Space Mono |
| Corners | Square by default; 2px panels, 4px controls; app icon 22.9% |
| Red on dark | Only as a filled tile. Never red text or a bare red mark on ink (2.1:1). |

## Visual foundations

- **Red is a signal, not a wash.** The mark, one accent, or a full red tile. Keep red to about a tenth of any surface; never use it for body text, tints, gradients or backgrounds behind long copy.
- **Square and exact.** Square corners, 1px hairlines (`line`), no drop shadows, no glows, no gradients. Depth comes from `surface-raised` and `surface-sunken`, not from blur.
- **Weight contrast is the signature.** Bold next to light, as in the wordmark. Use it for display lines and covers, at a word break, at most once per view.
- **The node.** A small red square can close a layout: the end of a rule, a progress marker, a bullet in a list of deliverables. It is always a square, never a dot, and always set apart by a gap.
- **Paper, not white.** Light screens use `paper`. Pure `white` is for the light app-icon tile and print stock. Apps are dark by default ([Interface](06-Interface.md#theme)).

## Iconography

Line icons on a 24px grid with a 2px stroke, square caps and mitred joins, matching the mark's hard corners. No filled or two-tone icons, no rounded caps. Lucide works if you override its caps and joins to `square` / `miter`; icons take `text` or `text-muted`, and `brand` only for the one active or selected state. Never put an icon inside the logo or next to it as part of the lockup.

## Content fundamentals

### Naming

- **Korean is authoritative:** 미래 리서치 (one space). The English name is derived from it.
- **English:** Mirae Research in running text, title case. Not MIRAE RESEARCH in sentences, not "MR", and not "Mirae" on its own in formal writing.
- **Japanese:** ミレリサーチ, with no space and no middle dot.
- **Legal footer:** 미래 리서치 · 사업자등록번호 726-15-02574.

### Slogan

**Software for a better tomorrow.**

- Set it as live text in sentence case, full stop included.
- It is a line of copy, not part of the logo: never attach it to a lockup or set it inside the logo's clear space.

### Voice

Plain, specific and engineering-literate. Say what gets built, where it runs, when it ships and who owns it afterwards.

- Do: "We deploy to your Kubernetes cluster in week three, then train your team to run it."
- Do: "Runs on your hardware or in your cloud account."
- Don't: "Revolutionary AI-powered digital transformation."
- Don't: exclamation marks, emoji, or claims you can't measure.

### Describing what we do

Draft boilerplate. Approve before first use.

- **EN:** Mirae Research builds software tailored to each client and deploys it fast, on-premises or in the cloud. Every engagement includes the initial deployment and training for the client's DevOps team, so the system is theirs from day one.
- **KO:** 미래 리서치는 고객 맞춤형 소프트웨어를 개발하고, 온프레미스 또는 클라우드 환경에 빠르게 배포합니다. 모든 프로젝트에는 초기 배포와 고객사 DevOps 팀 교육이 포함되어, 첫날부터 고객이 직접 운영할 수 있습니다.
- **JA:** ミレリサーチは、お客様ごとに最適化したソフトウェアを開発し、オンプレミスまたはクラウドへ迅速に導入します。すべての案件に初期導入とDevOpsチームへのトレーニングが含まれ、初日から自社で運用できます。

## Open items

- CMYK and Pantone references for `#9F0000` and `#15171A` are not set. Get a printer drawdown before the first print run and record it in Colour.
- The boilerplate above is a draft.
- Korean and Japanese versions of the slogan are not set.
