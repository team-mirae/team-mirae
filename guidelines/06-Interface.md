# Interface

Rules for the web UI of our apps. They sit on top of Layout & iconography and Applications. **superpos** (`@team-mirae/superpos`), our React/TypeScript framework, implements them; the name comes from superposition, because it shows everything at once. Write it in lowercase as one word.

The idea: everything a person can do is visible on the screen. Nothing important hides behind a menu, a hover, a modal or a gesture.

## Show the options, don't bury them

Avoid dropdowns and buried menus whenever possible. If a choice fits on screen, show every option and let people pick one with a single click.

Do:

```
Simple | Advanced | Custom
```

Don't:

```
[Simple (v)]
```

- **A few exclusive options:** a segmented control. All options visible, the selected one marked with a `surface-raised` fill, or a `brand` fill with `on-brand` text for the one active control in view.
- **A setting with two values:** a labelled segmented control (`On | Off`, `Monthly | Yearly`) that names every value, not a switch or toggle button whose meaning depends on its current look.
- **Actions on an item:** visible buttons on the row or in the toolbar, not a "⋯" or right-click menu.
- **Settings:** one page with every setting visible, grouped under headings, not panels hidden behind menus.
- **When a row doesn't fit:** it keeps to one line and scrolls sideways, with a fade at the cut edge to show there is more. Never collapse it into a menu.

A dropdown or menu is acceptable only when the options can't be shown at once: a long list (countries, time zones, accounts) or a list whose length grows with the data. Make it searchable if it has more than about 10 items.

## Stateless: no modes to keep track of

People should never have to remember what state the app is in. The same action does the same thing every time, whatever was clicked before. Keep things stateless unless state is absolutely necessary, and showing a state on screen does not make it acceptable.

- **No modes.** No edit mode, selection mode, view mode or "lock" toggle that changes what clicks and keys do. Fields are editable where they stand; row checkboxes are always there.
- **No toggle buttons.** A button does one named thing ("Archive", "Restore"), never flips between two meanings. Where a two-way choice must be kept, name both values (`On | Off`).
- **If a toggle is unavoidable, its label says what pressing it does**, as a full action: `Make visible`, or `Visibility (press to turn on)`. Never a bare state such as `Visible` or `Not visible`, which leaves people guessing whether it describes now or what comes next. The label and tooltip change with the state so they always describe the next press: `Make visible` becomes `Hide`.
- **No sticky or pending input.** No sticky modifiers, no keyboard chords that wait for a second key (`g` then `i`), no vim-style modes. Holding a key (Alt to keep loading rows) is fine, because letting go ends it.
- **No multi-step wizards.** Put the whole task on one page, so nothing done on an earlier step is hidden.
- **When state can't be avoided** (filters, an unfinished inline confirm, loaded rows), keep it visible, in the URL, scoped to one view, and one click from cleared. It never carries over to another page by surprise.


- **Desktop:** visible tabs or a sidebar. No nested menus.
- **Mobile:** a bottom tab bar with at most five top-level sections, always visible. Deeper levels become tabs on the page itself. No hamburger menu or drawer.
- **Account:** no avatar menu. On desktop the sidebar ends, below a hairline, with the person's name (a link to their profile), `Settings` and `Sign out` as visible items. On mobile, Settings is a bottom tab, and the Settings page holds the profile and a `Sign out` button.

## Every icon has a tooltip

- Every icon in the UI, whether a button, a link or a status indicator, shows a tooltip on hover and keyboard focus that says what it is or what it does.
- Write the tooltip as a short label or action ("Copy link", "Archive", "Synced 2 minutes ago"), sentence case, no full stop. Add the keyboard shortcut if there is one ("Search · /").
- An icon-only button also carries the same text as its accessible name (`aria-label`), so screen readers get it too.
- **On touch devices** there is no hover, so icon buttons show their tooltip text as a visible label next to or under the icon.
- Prefer an icon with a visible text label to an icon alone. Icon-only is for toolbars and dense rows where the meaning is conventional (close, copy, delete).
- Icons follow Layout & iconography: 2px stroke, square caps, mitred joins, `text` or `text-muted`.

## Editing: in place or on a page, never in a modal

- **Small edits** happen in place: click the value, edit it, done.
- **Creating or editing a whole record** (an invoice, a contact) opens a dedicated page with its own URL (`/invoices/new`, `/invoices/142/edit`).
- No modal dialogs. They hide the context people are working in and can't be linked.
- **Saving is automatic.** Each field saves on change or blur, and a visible status says what happened: "Saving…", "Saved 12:04", or an error. There is no Save button to forget.

## Validation: show the rules before they're broken

- Each field shows its constraints under it before anyone types ("8+ characters · a number"), and ticks each one off live as the value meets it.

```
Password  [••••••      ]
          ✓ 8+ characters   ✕ a number
```

- An error message is only for what a visible rule can't express ("This email is already in use"). It appears under the field and clears as soon as the problem is fixed.
- A field that breaks a rule is not autosaved, and its status says so.

## Destructive actions: confirm in place

Delete, void, revoke and similar actions ask for confirmation in place. The button turns into the question and the answer, with no dialog:

```
[Delete]   →   Delete invoice? [Yes] [No]
```

Name the thing in the question ("Delete invoice?", not "Are you sure?").

## Feedback: next to the cause, and it stays

- Results and errors appear where the action happened: under the field, beside the button, at the top of the table they affect.
- They stay until they are resolved or dismissed. No toasts that vanish before they are read.
- An error says what failed and what to do: "Couldn't send: mailbox full. Retry".
- **The one toast:** on a first visit, if the browser's language is Korean or Japanese, a toast offers to switch language ("한국어로 보기"). It stays until accepted or dismissed, then never appears again.

## Tables

- Filters sit in a visible bar above the table: segmented controls for status, a search field, a date range. No filter popovers in column headers.
- Click a column header to sort; the sorted column shows its direction.
- Figures are right-aligned with tabular numerals.

## Long lists: load more, visibly

- A long list shows its first batch and, at the bottom, a visible button with the counts: `Show 50 more (1,234 left)`. The total is always shown.
- **Space** at the end of a list loads the next batch: once the page is scrolled to the bottom, Space (the browser's page-down key) loads more instead of doing nothing. The button's tooltip says so.
- **Hold Alt (Option on Mac) while scrolling** for infinite scroll: rows keep loading as long as the modifier is held. The button's tooltip says so.
- How many rows are loaded is part of the URL, so a reload or link shows the same rows.

## Loading: layout first, then data

- Controls, headers and filters render immediately and stay usable while data loads. Only the data area waits.
- The data area shows quiet placeholder rows (`surface-sunken` bars at the size of real rows), so nothing jumps when the data arrives.
- No full-page spinners and no blocking overlays.

## Empty states: say why, offer the next step

- One line that says why it's empty, specifically: "No invoices yet." or "No draft invoices in December 2026."
- Then a visible button for the obvious next step: `New invoice`, or `Clear filters` when filters are the reason.
- No illustrations or mascots.

## State lives in the URL

Anything that changes what you see is in the URL: the page, the open item, the selected tab, filters, sort and the choice in a segmented control. Every view can be linked, bookmarked and reloaded exactly.

```
/books/2026?tab=entries&status=draft&sort=-date
```

## Keyboard

Every action is visible on screen first. Keyboard shortcuts only speed it up, and each one is shown in its control's tooltip. A command palette (⌘K / Ctrl+K) is welcome, but never the only way to reach something.

## Density

Compact by default: 32px rows and controls, `body-small` in tables. A dense screen leaves room for every option to stay visible.

## Theme

- **Apps are dark by default.** Settings offers `Dark | Light | System`. Light is used only when the person chooses it, and System follows the device. (Marketing pages and documents stay on `paper`; see Colour.)
- Use the semantic tokens and both themes work. In dark, `brand` is a fill only: a red control carries `on-brand` text, and red is never used as text or a bare mark on `ink`.

## Language

- English by default. Settings offers `English | 한국어 | 日本語`.
- Korean and Japanese visitors get the one-time toast described under Feedback.

## Dates, times and numbers

| | Format | Example |
| --- | --- | --- |
| Date | `yyyy-mm-dd` in every language | 2025-04-22 |
| Time | 24-hour `hh:mm`, or `hh:mm:ss` where seconds matter | 01:02 · 03:04:59 |
| Date and time | date, space, time | 2025-04-22 03:04 |
| Day of the week | Short name, not shown in dates unless needed | Mon, Tue · 월, 화 · 月, 火 |
| Week | Starts on Monday | |
| Numbers | The UI language's convention | 1,234,567.89 |
| Time zone | The browser's zone, changeable in Settings; name it wherever it could be ambiguous | 14:05 KST |

## Checklist

- [ ] No dropdown where the options would fit on screen.
- [ ] No action reachable only through a "⋯" menu, right-click, hover, ⌘K or a shortcut.
- [ ] No hamburger menu; mobile uses a bottom tab bar.
- [ ] No modal dialogs; records open on pages with their own URL.
- [ ] No modes, toggle buttons, switches, chords or wizards; the same action always does the same thing.
- [ ] Any unavoidable toggle is labelled with the action it performs (`Make visible`), never a bare state (`Visible`).
- [ ] Every icon has a tooltip on hover and focus, a visible label on touch, and an `aria-label` when icon-only.
- [ ] Destructive actions confirm in place and name the thing.
- [ ] Changes save automatically and show their status.
- [ ] Feedback appears next to its cause and stays until resolved or dismissed.
- [ ] The URL reproduces the view exactly.
- [ ] No avatar menu; Settings and Sign out are visible.
- [ ] Field rules are shown before typing and tick off live.
- [ ] Long lists show totals and a `Show more` button; Space at the end and Alt+scroll load more.
- [ ] Controls render before data; loading uses placeholder rows, not spinners.
- [ ] Empty states say why and offer the next action.
- [ ] Dark by default; dates `yyyy-mm-dd`, times 24-hour, weeks start Monday.
