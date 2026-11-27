---
name: ui-style-sony-ericsson
description: Use when styling, theming or branding a website/app to look like a Sony Ericsson feature phone (Java Platform 8 handsets, UI Rulebook 2009) — e.g. "Sony Ericsson look", "2008 feature phone UI", "G705 / W595 / K850 style", "lime green highlight bar", "soft key bar with Options / Select / Back", "3x4 icon main menu", "retro phone look", "candybar phone website".
---

# Sony Ericsson feature phone (UI Rulebook, 2009)

## Overview

This is the late-2000s Sony Ericsson handset interface described in the *Sony Ericsson UI Rulebook* (dated October 2008, published 2009) for Java Platform 8 phones such as the G705. You recognise it from a screenshot by four things: a **240×320 portrait screen split into status bar / content area / soft key area**, a **centred grey title on a silver gloss title bar**, a **rounded glossy lime-green highlight bar** (light upper half, darker lower half) that marks the one focused row, and a **soft key bar** whose left/middle/right labels (`Options` · **`Select`** · `Back`) are the only buttons. Overlays (Option menu, dialogues) sit on a grey-dimmed copy of the view.
Source: [Sony Ericsson UI Rulebook (2009) on aresluna.org](https://aresluna.org/ui-style-guides/Sony%20Ericsson/Sony%20Ericsson%20UI%20Rulebook%20(2009).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/sony-ericsson/`); every `ui-style-*` skill uses the same file names. `tokens.css` imports **Signika** from Google Fonts.
2. Link `tokens.css`, then `components.css`.
3. Put `class="se"` on `<body>`. Build one `.se-screen` containing `.se-statusbar`, a `<main class="se-views">` of `<section class="se-view">` screens, the overlay `<dialog>`s, and `.se-softkeys`. On desktop wrap it in `.se-stage > .se-handset` (the phone body is drawn in CSS); below 640px the handset disappears and the screen becomes the page.
4. Themes: default is the silver/lime theme. Add `data-se-theme="amber"` (orange highlight) or `data-se-theme="night"` (dark wallpaper theme, sets `color-scheme: dark`) on `<html>`. Add `.se-screen--wallpaper` while a standby/home view is shown.
5. **Read `example.html` before building.** It contains the view stack, the soft key logic, 5-way key navigation, the Option menu, dialogues, tabs, the icon grid and the booking form.

Files: `tokens.css` (`--se-*`), `components.css` (`.se-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| Screen | `360×480` CSS px (`--se-screen-w/h`) | QVGA 240×320 at 1.5× (stated p. 6) |
| Status / title / soft key bar | `30` / `46` / `42` px | measured from screenshots pp. 22–33 |
| List row / two-row item | `44` / `70` px | measured |
| Highlight gel | `#dcf7a6 → #b2ea55` ‖ `#78c22a → #66b822`, edge `#5a9a2c`, ink `#083b00` | sampled pp. 22–25 |
| Title bar | `#ffffff → #f1f1f1 → #cbcbcb`, text `#5c5c5c` | sampled (text darkened for contrast) |
| Content area | `#f8f8f8 → #d6d6d6` vertical gradient | sampled |
| List text / secondary | `#262626` / `#4a4a4a` | sampled |
| Popup / dialogue | `#ffffff → #e3e3e3`, border `#8a8a8a`, radius 3px | sampled pp. 22, 31, 33 |
| Dim veil behind overlays | `rgba(150,152,152,.62)` | observed p. 18 / 22 |
| Font | Signika 400/600 | substitute for the handset's humanist sans |
| Type sizes | list/title 24, MSK 21 bold, LSK/RSK 18, secondary 17 | from the 20/18 px rule (p. 6) |

## Typography

- **Original:** Sony Ericsson's own humanist sans in the phone ROM. The Rulebook (p. 6) gives only two sizes: **18 Regular** for LSK, RSK and secondary row text; **20 Bold / 20 Regular** for MSK, titles and main list elements — on a 240-pixel-wide screen. That is large type: about seven list rows fill the content area.
- **Web substitute:** **Signika** (OFL, Google Fonts) — soft, open humanist forms at the same weight. Fallbacks: `"Trebuchet MS", "Segoe UI", Arial, sans-serif`. Do not embed the handset font.
- **Roles (CSS px):** title bar 24 regular, grey; main list rows 24 regular; MSK 21 **bold**; LSK/RSK 18 regular; second row of a two-row item 17; paragraph/help text 18; status-bar clock 13 semibold; standby clock 44 light.
- No italics or all-caps in chrome. Titles are never bold — boldness belongs to the MSK label only.

## Colour

| Role | Default | Night theme |
|---|---|---|
| Content area | `#f8f8f8 → #d6d6d6` | `#10263a → #07131d` |
| Title bar | `#fff → #f1f1f1 → #cbcbcb`, 1px `#b9b9b9` rule | `#3a4c5c → #131d26` |
| Text / secondary / disabled | `#262626` / `#4a4a4a` / `#8f8f8f` | `#f2f6f4` / `#c6d3cf` / `#7f8f8b` |
| Highlight gel | lime (above), ink `#083b00` | same lime |
| Soft key bar | `#fff → #e2e2e2`, 1px `#b8b8b8` top rule, text `#2f2f2f` | dark gloss, white text |
| Status bar | `#fff → #ececec`; signal `#2f74c8`, battery `#4fb52a` | dark |
| Popups | `#fff → #e3e3e3`, border `#8a8a8a` | `#2b3a48 → #16212b` |
| Tabs | idle `#e6e6e6 → #c4c4c4`, active `#ffffff`, edge `#9b9b9b` | dark |
| Error ink (web addition) | `#b3121b` on `#fff1f1` | `#ff8a8a` on `#3a1418` |

**How the gloss is built.** Every glossy surface is a vertical gradient with a hard step at the middle: the highlight gel is light lime in its upper half and a deeper green in its lower half, plus a 1px white inner top line (`inset 0 1px 0 rgba(255,255,255,.55)`) and a 1px darker green outline with 4px corners. The title bar and soft key bar use the same idea in silver. There are no bevels or drop shadows on controls; only popups get a soft 3px shadow.

**Theme highlight colours.** Sony Ericsson themes recoloured the highlight; the Rulebook's camera/landscape screenshots use an amber gel (p. 16), which `data-se-theme="amber"` reproduces. Keep one highlight colour per site.

## Layout & spacing

- **Display anatomy (p. 4):** status bar (system indicators only — apps may not add their own) → content area → soft key area with three labels. Optionally a **tabs row** above the title (p. 25, p. 41).
- **Screen size (p. 6):** QVGA 240×320. Render at 1.5× (360×480 CSS px) on desktop; full width under 640px.
- **Rows:** single-row items 44px, two-row items 70px, highlight inset 3px from the left edge, text inset 6–8px. No separators between rows: the highlight alone shows position.
- **Option menu (p. 22):** shows up to **six items** without scrolling; anchored bottom-left above the LSK, ~90% screen width.
- **Dialogues:** centred panel inset ~14px from the screen edges, 18px top padding, message centred; a short centred rule (half the panel width) separates a message from a list of choices (p. 33).
- **Main menu:** 3 columns × 4 rows of icons filling the content area; no labels under icons — the **title bar shows the focused item's name**.
- **Option groups:** a radio/checkbox group ends with a 14px gap before the next field (`--se-group-gap`); never zero.
- **Scroll indicator:** a 6px bar on the right edge, light track `#e1e1e1`, dark thumb `#727272`, only when the view overflows (p. 40).

## Components

| Component | Look & states | Class |
|---|---|---|
| Handset body (desktop) | Black gloss phone body, earpiece, generic name, soft key bars, 5-way ring with metal centre, call/end discs, small keys | `.se-stage`, `.se-handset`, `__top`, `__ear`, `__brand`, `.se-keys`, `__side`, `.se-hwkey` (`--soft`, `--call`, `--end`, `--small`), `.se-nav` + `__up/__down/__left/__right/__ok` |
| Screen | 360×480 window with 2px black glass edge | `.se-screen`, `--wallpaper` |
| Status bar | Signal bars, `3G` badge, indicator, clock, battery; system-only | `.se-statusbar`, `__signal`, `__net`, `__ind`, `__clock`, `__battery` |
| View | One screen at a time; `hidden` on the others | `.se-views`, `.se-view`, `__body`, `__pad` |
| Title bar | Centred grey title, optional 24px icon left of it, optional small second line | `.se-titlebar`, `__title`, `__icon`, `__aside`, `--two`, `__sub` |
| Tabs | Icon-only tabs, active tab white and taller, joined to the title bar; the title shows the tab's name | `.se-tabs`, `.se-tab[aria-selected]`, `.se-tabpanel` |
| List item | Plain row; focus = lime gel. Disabled = grey text, still focusable so the MSK can explain | `.se-list`, `.se-item`, `__icon`, `__text`, `__label`, `__sub`, `__value`, `__arrow` |
| Two-row / expanding | `--two` always shows the second row; `--expand` shows it only on the highlighted item (p. 25) | `.se-item--two`, `.se-item--expand` |
| Selection lists | Radio (single choice) and check (multi-select) inside a `label.se-item` | `.se-radio`, `.se-check` |
| Main menu grid | 3×4 icons, focused cell gets the lime gel and the icon grows 18% | `.se-grid`, `.se-grid__cell` |
| Picture grid | 3 columns; focus = 3px lime frame | `.se-thumbs`, `.se-thumb` |
| Soft keys | LSK left (regular), MSK centre (bold), RSK right; empty label = hidden | `.se-softkeys`, `.se-softkey--lsk/--msk/--rsk` |
| Option menu | White-to-grey panel bottom-left over the dimmed view; `Select`/`Back` soft keys | `.se-overlay.se-options`, `.se-options__panel`, `.se-options__sep` |
| Dialogue | Centred panel, optional 56px icon, message, optional rule + choice list | `.se-overlay.se-dialog`, `.se-dialog__panel`, `__icon`, `__msg`, `__rule` |
| Progress | Grey-framed white bar with diagonal lime stripes; `--busy` animates (p. 26) | `.se-progress`, `__bar`, `--busy` |
| Text field | White, 1px grey border, inner top-left shadow; focus = lime ring; input-mode chip (`Abc`, `T9`) | `.se-field`, `.se-label`, `.se-field-mode`, `.se-fieldrow` |
| Select | Same as field with a small chevron | `select.se-field` |
| Button (web only) | Silver gloss pill; focus/default = lime gel | `.se-btn`, `--default`, `.se-btnrow` (centred) |
| Slider | Native range tinted lime | `.se-slider` |

`.se-field` covers `input[type=text|email|tel|date|time|datetime-local]`, `textarea` and `select`.

**Title semantics (one rule):** the standby/home view holds the page's only `<h1>` in its body. Every other view's title-bar text is that view's real `<h2>` (`.se-titlebar__title`) and labels the `<section>` via `aria-labelledby`. The main-menu title changes with focus and is still the view's `<h2>`.

### Markup cheatsheet

| Class | Minimal markup |
|---|---|
| `.se` | `<body class="se">` |
| `.se-stage` / `.se-handset` | `<div class="se-stage"><div class="se-handset"><div class="se-handset__top"><span class="se-handset__ear"></span><span class="se-handset__brand">nordlys</span></div>…</div></div>` |
| `.se-screen` | `<div class="se-screen se-screen--wallpaper">…</div>` |
| `.se-statusbar` | `<div class="se-statusbar" aria-hidden="true"><span class="se-statusbar__signal"><i></i><i></i><i></i><i></i><i></i></span><span class="se-statusbar__net">3G</span><span class="se-statusbar__clock">10:58</span><span class="se-statusbar__battery"></span></div>` |
| `.se-view` | `<section class="se-view" data-lsk="Options" data-msk="Select" data-rsk="Back" aria-labelledby="t1" hidden>…</section>` |
| `.se-titlebar` | `<header class="se-titlebar"><svg class="se-titlebar__icon">…</svg><h2 class="se-titlebar__title" id="t1">Opening hours</h2></header>` |
| `.se-titlebar--two` | `<header class="se-titlebar se-titlebar--two"><h2 class="se-titlebar__title">Gallery</h2><span class="se-titlebar__sub">Celadon vase</span></header>` |
| `.se-tabs` | `<div class="se-tabs" role="tablist"><button class="se-tab" role="tab" aria-selected="true" aria-controls="p1"><svg>…</svg><span class="se-vh">Classes</span></button></div>` |
| `.se-view__body` | `<div class="se-view__body">…</div>` (scrolls; `.se-view__pad` adds side padding) |
| `.se-list` / `.se-item` | `<ul class="se-list"><li><button class="se-item" type="button"><span class="se-item__label">News</span><span class="se-item__arrow"></span></button></li></ul>` |
| `.se-item--two` | `<button class="se-item se-item--two"><span class="se-item__text"><span class="se-item__label">Ringtone</span><span class="se-item__sub">Default</span></span></button>` |
| `.se-item--expand` | `<button class="se-item se-item--expand"><span class="se-item__text"><span class="se-item__label">Wheel basics</span><span class="se-item__sub">Thu 18:00</span></span></button>` |
| `.se-radio` / `.se-check` | `<label class="se-item"><input class="se-radio" type="radio" name="t"> Amber</label>` |
| `.se-grid` | `<ul class="se-grid"><li><button class="se-grid__cell" aria-label="Opening hours"><svg>…</svg></button></li></ul>` |
| `.se-thumbs` | `<ul class="se-thumbs"><li><button class="se-thumb" aria-label="Vase"><img alt=""></button></li></ul>` |
| `.se-softkeys` | `<nav class="se-softkeys" aria-label="Soft keys"><button class="se-softkey se-softkey--lsk">Options</button><button class="se-softkey se-softkey--msk">Select</button><button class="se-softkey se-softkey--rsk">Back</button></nav>` |
| `.se-options` | `<dialog class="se-overlay se-options"><ul class="se-options__panel se-list"><li><button class="se-item">Call</button></li></ul></dialog>` |
| `.se-dialog` | `<dialog class="se-overlay se-dialog"><div class="se-dialog__panel"><p class="se-dialog__msg">Delete photo?</p></div></dialog>` |
| `.se-dialog__rule` | `<hr class="se-dialog__rule">` then a `.se-list` of choices |
| `.se-progress` | `<span class="se-progress" role="progressbar" aria-valuenow="64"><span class="se-progress__bar" style="--se-value:64%"></span></span>` |
| `.se-form` / `.se-field` | `<div class="se-fieldrow"><label class="se-label" for="n">Name <span class="se-required" aria-hidden="true">*</span></label><input class="se-field" id="n" required aria-describedby="n-e"><p class="se-error" id="n-e" hidden>Enter your name.</p></div>` |
| `.se-legend` | `<p class="se-legend"><span class="se-required" aria-hidden="true">*</span> Required</p>` |
| `.se-group` | `<fieldset class="se-group"><legend>Class</legend><ul class="se-list">…</ul></fieldset>` |
| `.se-btn` | `<div class="se-btnrow"><button class="se-btn se-btn--default">Book</button></div>` (row is centred) |
| `.se-standby` / `.se-hero` | `<div class="se-standby"><div class="se-standby__clock">10:58</div><div class="se-standby__date">…</div><div class="se-hero"><h1 class="se-hero__title">Nordlys Ceramics</h1><p class="se-hero__tag">…</p><dl class="se-hero__facts"><div><dt>Open today</dt><dd>10–18</dd></div></dl></div></div>` |
| `.se-kv` | `<dl class="se-kv"><div class="se-kv__row" tabindex="0"><dt>Friday</dt><dd>10:00–17:00</dd></div></dl>` |
| `.se-price` | `<button class="se-item se-item--two se-price"><span class="se-item__text"><span class="se-price__head"><span class="se-item__label">Taster</span><span class="se-price__amount">450 kr</span></span><span class="se-item__sub">2 hours</span></span></button>` |
| `.se-address` | `<address class="se-address">Kyrkogatan 11B<br>222 22 Lund</address>` |
| `.se-text` | `<div class="se-text"><p>…</p></div>` (help text / prose) |
| `.se-footer` | `<p class="se-footer">© 2026 Nordlys Ceramics</p>` |
| `.se-empty` | `<p class="se-empty">No news</p>` |
| `.se-keys` | `<div class="se-keys"><div class="se-keys__side"><button class="se-hwkey se-hwkey--soft" aria-label="Left soft key"></button><a class="se-hwkey se-hwkey--call" href="tel:…"><svg>…</svg></a><button class="se-hwkey se-hwkey--small">≡</button></div><div class="se-nav"><button class="se-nav__up"></button><button class="se-nav__left"></button><button class="se-nav__ok"></button><button class="se-nav__right"></button><button class="se-nav__down"></button></div><div class="se-keys__side">…<button class="se-hwkey se-hwkey--end">…</button></div></div>` |
| `.se-statusbar__ind` | `<svg class="se-statusbar__ind">…</svg>` (one system indicator, e.g. new message) |
| `.se-item__icon` | `<a class="se-item" href="tel:…"><svg class="se-item__icon">…</svg><span class="se-item__text">…</span></a>` |
| `.se-item__value` / `__arrow` | `<span class="se-item__value">On</span>` right-aligned value; `<span class="se-item__arrow"></span>` submenu marker |
| `.se-row` | `<div class="se-row">Static text row</div>` (non-focusable row) |
| `.se-hl` | add to any element to paint the highlight gel statically (`.is-hl` does the same on items) |
| `.se-dialog__icon` | `<svg class="se-dialog__icon"><use href="#warn"/></svg>` above `.se-dialog__msg` |
| `.se-progress--busy` | `<span class="se-progress se-progress--busy" role="progressbar" aria-label="Sending"><span class="se-progress__bar"></span></span>` |
| `.se-options__sep` | `<li class="se-options__sep" role="separator"></li>` between Option-menu groups |
| `.se-titlebar__aside` | `<span class="se-titlebar__aside">1/4</span>` small counter at the right of the title |
| `.se-slider` | `<input class="se-slider" type="range">` |
| `.is-pressed` (static) | `<button class="se-btn is-pressed">Book</button>` · `<button class="se-softkey se-softkey--lsk is-pressed">Options</button>` (pressed state drawn without a press) |
| `.se-scroll` | `<div class="se-scroll" style="height:200px"><ul class="se-list">…</ul></div>` (any scrolling box with the view's square grey indicator) |
| `.se-field:disabled` | `<input class="se-field" disabled>` greys the text and drops the inner shadow |
| `.se-vh`, `.se-skip` | visually hidden text; skip link |

### Content patterns

- **(a) Key–value rows:** `.se-kv` — label left, value right in the secondary colour; each row is focusable and takes the gel.
- **(b) Price list:** two-row items (`.se-item--two.se-price`): name and price on row one at full list size (price semibold), description on row two. Use tabs to split categories.
- **(c) Hero / header:** the standby view is the hero: wallpaper screen, big clock top-right, the `<h1>` near the bottom with a tagline and a translucent `dl.se-hero__facts` (opening hours today) directly under it. On phones it is the first screen, so the facts come before everything else. Soft keys there are shortcuts (`Hours` · **`Menu`** · `Contact`).
- **(d) Address / contact:** `<address class="se-address">` at the top of the Contact view, followed by two-row link items whose second row is the full `tel:` / `mailto:` value; the MSK label changes per item (`Call`, `Send`, `Go to`).
- **(e) Required + errors:** `*` marker (`aria-hidden`) + `required` + a `* Required` legend line. On `Send`, invalid fields get `aria-invalid="true"` and an inline `.se-error` linked by `aria-describedby`; a dialogue states the outcome (`Could not send booking.` / `2 fields need attention.`) and `OK` moves focus to the first bad field.
- **(f) Option groups:** `fieldset.se-group` of `label.se-item` radios/checks, with the 14px gap before the next field.
- **Footer:** one quiet centred 13px line at the end of a view's scroll (`.se-footer`) — the phone has no page footer; the soft key bar is the permanent bottom edge.

## Voice & copy

- **Soft key labels** come from the Rulebook's list (pp. 44–46): `Options` (LSK), `Select`, `Open`, `View`, `Go to`, `Add`, `Call`, `Send`, `Save`, `Edit`, `Mark`/`Unmark`, `Continue`, `Yes` (MSK), `Back`, `Cancel`, `Exit`, `No` (RSK). One or two words, sentence case. Paired labels swap on the same key (`Mark`↔`Unmark`, `Play`↔`Pause`).
- **Placement:** the primary action is always on the MSK; the LSK holds a secondary action or `Options`; the RSK is `Back`/`Cancel`. Never put a destructive action (`Reset`, `Delete`) on the MSK or RSK; `Reset` and `Delete` live on the LSK or in the Option menu, last in their group.
- **Never** show `OK` and `Back` together when they do the same thing (p. 7).
- **Labels, titles, menu items:** sentence case (`Opening hours`, `Send to a friend`), not Title Case. Page prose: ordinary sentences.
- **Questions:** short and active — `Delete booking?`, `Reset booking form?`, not "Would you like to…". Answer keys `Yes` (MSK) / `No` (RSK).
- **Errors (p. 33):** permanent failure → `Cannot <verb>` (`Cannot add to calendar`); temporary/partial → `Could not <verb>` (`Could not send booking.`). Never "Unable to…" or "… failed". Add the reason and a way out on the next line.
- **Empty lists:** say what is missing: `No news`, `No photos`.
- **Ellipsis:** not used on soft keys or menu items — the phone never marked "opens a dialogue". Use it only for truncated text that does not fit.
- Neutral, positive, not chatty. Leave ~30% room for translation.

## Interaction principles

- **Soft keys are the buttons.** Every view states its three commands in the soft key bar; do not scatter buttons in the content (p. 7, p. 17).
- **One highlight, always visible.** Exactly one element carries the lime gel; on entering a view it starts on the topmost item (p. 40).
- **Up/Down move, highlight loops** from the bottom back to the top; at least one item stays visible below the highlight while scrolling (p. 40).
- **Left/Right switch tabs** in a tabbed view; avoid horizontal controls inside tabs. Back from a tab goes to the previous view, not the previous tab (p. 41).
- **Grids:** left/right wraps to the next row; up/down loops within the column (p. 41).
- **Option menu is context-sensitive:** item actions first, view actions under them, irreversible ones last; disabled items stay visible when the user can fix the reason, and the MSK becomes `Info` to explain (pp. 22–23).
- **Confirm deletes and lost data, not everything else** (pp. 19, 30–31): sending needs no confirmation; leaving a half-filled form does.
- **Feedback:** wait indicator for 1–5 s, progress dialogue beyond 5 s; success notes disappear on their own, failures need `OK` (pp. 26–27).
- **Back never opens an overlay**; it closes the current one or goes one level up (p. 29). End returns to standby.

## Adapting to a modern website

- **Responsive:** ≥640px shows the handset centred with explanatory text beside it; the screen keeps 360×480 and its content area scrolls. <640px drops the handset: the screen is the page, the status bar is sticky at the top and the soft key bar is fixed at the bottom (add bottom padding equal to its height). Never use `vh` units on `html`/`body`/page wrappers; the example sets `--se-avail` from `innerHeight` instead.
- **Keyboard:** Arrow keys = 5-way key, Enter = MSK, Escape = RSK. Tab still reaches every control and the soft keys. Do not intercept arrows inside text areas, selects and date fields.
- **Pointer (web addition):** hovering moves the single highlight; clicking a row runs its MSK action; tapping an expanding item first expands it. Soft keys are clickable.
- **Accessibility:** real `<section>`/`<h2>` views, `role="tablist"`, `<dialog>` overlays, `<address>`, `aria-describedby` errors. Highlight ink `#083b00` on the gel is above 7:1; title grey `#5c5c5c` on the title bar passes for 24px text. Error text uses red plus a left bar, not colour alone.
- **Reduced motion:** the grid icon zoom and the busy-stripe animation stop.
- **How much:** for a whole site use the full handset; for accents, borrow the soft key bar and the lime highlight on lists — but keep them together, since the gel without soft keys reads as generic "green".

## Common mistakes

| Mistake | Fix |
|---|---|
| Flat modern green (`#22c55e`) row highlight | Two-tone gel: light top half, darker bottom half, white top line, darker edge, 4px radius |
| Buttons inside the content ("Submit", "Learn more") | Put commands on the soft keys: secondary LSK, primary MSK (bold), Back/Cancel RSK |
| Bold or left-aligned black titles | Centred, regular-weight, mid-grey title on the silver gloss bar |
| Small 14px desktop text in lists | Large phone type: 24px list rows, ~7 rows per screen |
| Separators/borders between list rows | No rules; only the highlight shows position |
| `OK` and `Back` both on screen with the same result | Drop one; use the MSK |
| Error copy like "Submission failed" | `Could not send booking.` + reason; permanent: `Cannot …` |
| Dialogue as a full-screen modal page | Small centred panel over the grey-dimmed view, soft keys change to `Yes`/`No` or `OK` |
| Options menu as a dropdown under a button | Popup anchored bottom-left above the LSK, max 6 visible rows |
| Copying the maker's logo onto the phone body | Use a neutral or your own name; no vendor marks |

## Legal

Paraphrase the Rulebook; do not reproduce its text or screenshots. Do not use the Sony Ericsson name, the green liquid-identity logo, Walkman or Cyber-shot marks, or the phones' bundled icons and wallpapers — draw your own glyphs. Signika is licensed under the SIL Open Font License; the handset's system font is proprietary and must not be embedded. Describe the result as "inspired by 2000s Sony Ericsson phone UI", never as affiliated with or endorsed by Sony, Ericsson or Sony Ericsson.
