# Interface

Rules for the web UI of our apps. They sit on top of Layout & iconography and Applications.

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

- **A few exclusive options:** a segmented control. All options visible, the selected one marked (`surface-raised` fill, or `brand` for the one active control in view).
- **A few independent toggles:** checkboxes or switches, all visible.
- **Actions on an item:** visible buttons on the row or in the toolbar, not a "⋯" or right-click menu.
- **Navigation:** visible tabs or a sidebar, not nested menus.
- **Settings:** one page with every setting visible, grouped under headings, not panels hidden behind menus.

A dropdown or menu is acceptable only when the options can't be shown at once: a long list (countries, time zones, accounts), a list whose length grows with the data, or a narrow mobile layout where the visible version would not fit. When you use one, make it searchable if it has more than about 10 items.

## Every icon has a tooltip

- Every icon in the UI, whether a button, a link or a status indicator, shows a tooltip on hover and keyboard focus that says what it is or what it does.
- Write the tooltip as a short label or action ("Copy link", "Archive", "Synced 2 minutes ago"), sentence case, no full stop. Add the keyboard shortcut if there is one ("Search · /").
- An icon-only button also carries the same text as its accessible name (`aria-label`), so screen readers get it too.
- Prefer an icon with a visible text label to an icon alone. Icon-only is for toolbars and dense rows where the meaning is conventional (close, copy, delete).
- Icons follow Layout & iconography: 2px stroke, square caps, mitred joins, `text` or `text-muted`.

## Checklist

- [ ] No dropdown where the options would fit on screen.
- [ ] No action reachable only through a "⋯" menu or right-click.
- [ ] Every icon has a tooltip on hover and focus.
- [ ] Every icon-only button has an `aria-label`.
