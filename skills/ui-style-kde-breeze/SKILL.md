---
name: ui-style-kde-breeze
description: Use when styling, theming or branding a website/app to look like KDE Plasma Breeze (KDE Plasma 5 / Kirigami, KDE Human Interface Guidelines 2021) — e.g. "KDE look", "Breeze theme", "Plasma 5 style", "Breeze Dark", "Kirigami app", "Linux desktop UI", "Plasma Blue #3daee9", "System Settings / Dolphin look".
---

# KDE Plasma Breeze (KDE HIG, 2021)

## Overview

Breeze is the visual design of KDE Plasma 5 and the apps built on Qt Widgets and Kirigami. People recognise it right away by the **Cardboard Gray `#eff0f1` windows with Paper White `#fcfcfc` lists and fields**, the **Plasma Blue `#3daee9` used for selection, focus, checked boxes and radio dots**, the **slate-gradient window titlebar with round `? ˅ ˄ ⊗` buttons**, the 1px-bordered controls with a very slight top-to-bottom gradient and 3px radius, and the **dark Charcoal `#31363b` Plasma panel**. Layouts follow System Settings and Dolphin: a white sidebar list of monochrome-icon categories next to a gray page, with a toolbar that shows each icon beside its text. Everything is sized in Kirigami base units (gridUnit 18px, smallSpacing 4px, largeSpacing 8px) and set in Noto Sans 10pt.
Source: [KDE Human Interface Guidelines (2021)](https://aresluna.org/ui-style-guides/KDE/KDE%20Human%20Interface%20Guidelines%20(2021)/index.html) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into a folder of their own (e.g. `css/breeze/`). Every style skill ships files with these names. `tokens.css` loads **Noto Sans** and **Noto Sans Mono** from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="breeze"` on `<body>`. The page structure is `.breeze-desktop > .breeze-window` (titlebar, menubar, toolbar, `.breeze-split`, status bar), followed by an optional `.breeze-panel` as the last child of body.
4. Breeze (light, `color-scheme: light`) is the default. Add `data-theme="dark"` on `<html>` for **Breeze Dark**, which sets `color-scheme: dark`. The demo switches schemes from Settings › Breeze Dark Colors.
5. **Read `example.html` before you build anything.** It contains every pattern: the decorated window, menus, toolbar, the sidebar that turns into a global drawer, tabs, form layout and validation, the dialog and the panel.

Files: `tokens.css` (`--breeze-*`), `components.css` (`.breeze-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--breeze-window-bg` | `#eff0f1` | Cardboard Gray. Window, toolbar, page background [S] |
| `--breeze-view-bg` | `#fcfcfc` | Paper White. Lists, sidebar, line edits, menus [S] |
| `--breeze-text` | `#232629` | Shade Black, the normal foreground [S] |
| `--breeze-plasma-blue` | `#3daee9` | Selection, focus, checked indicator [S] |
| `--breeze-hover` | `#93cee9` | Hover Blue, the hover decoration [S] |
| `--breeze-link` | `#1f6fa3` | Links: Abyss Blue `#2980b9` [S] darkened to pass AA [A] |
| `--breeze-negative` / `neutral` / `positive` | `#da4453` / `#f67400` / `#27ae60` | Icon Red / Beware Orange / Noble Fir [S] |
| `--breeze-comp-bg` | `#31363b` | Charcoal Gray. Plasma panel, complementary set [S] |
| `--breeze-titlebar-top → bottom` | `#545f67 → #475057` | Active window decoration [M] |
| `--breeze-btn-top → bottom`, border | `#f1f2f3 → #e9eaeb`, `#b0b2b3` | Push button face [M] |
| `--breeze-frame-border` / `frame-fill` | `#bcbebf` / `#f3f4f4` | Tab pages, group boxes [M] |
| `--breeze-grid` / `s` / `l` | `18px` / `4px` / `8px` | gridUnit / smallSpacing / largeSpacing [S] |
| `--breeze-ctl-h` | `32px` | Buttons, line edits, combo boxes [S] |
| `--breeze-btn-minw` | `96px` | Minimum width of a text button [S] |
| `--breeze-radius` | `3px` | Controls and frames [M]. Checkboxes use `2px` |
| `--breeze-font` | Noto Sans 10pt | Hack (or Noto Sans Mono) for code [S] |

[S] = stated in the guide, [M] = measured from its screenshots. See SOURCES.md.

## Typography

- **Original:** Noto Sans at **10pt** for all UI text and Hack for code, file names and paths. Both are free, so you can load Noto Sans directly. Hack is MIT-licensed. The stack tries `Hack` first and falls back to Noto Sans Mono and then DejaVu Sans Mono.
- **Seven styles from the guide's Typography page**, which the guide gives as percentages of the 10pt base: Header 1 at 180% (`18pt`), Header 2 at 130% (`13pt`), Header 3 at 120% (`12pt`), Header 4 at 110% (`11pt`), Body at 100% (`10pt`), Code (Hack) at 100%, and Small at 80% (`8pt`). The tokens use `pt` so the sizes match a 96 dpi Plasma desktop.
- **Weights:** headings are Regular, not bold. Labels never use bold or italic. A rare "exceptional focus" title may be larger if it uses the **Light** weight (300). The hero `<h1>` follows that rule at `30pt` Light, and so does the light-gray app title in the toolbar. The sidebar section headers ("Appearance", "Workspace") are the only bold text.
- **Roles:** titlebar caption 10pt Regular, centred. Menu, button, list and form labels are Body. The page title (`.breeze-page__title`) is Header 1. Card titles are Header 4. Status bar text is Body in a muted colour.
- Keep multi-line text left-aligned. Centre a line only for a group box caption or a short legend.

## Colour

| Role | Token | Value |
|---|---|---|
| Window surface | `--breeze-window-bg` | `#eff0f1` |
| View surface (lists, fields, menus) | `--breeze-view-bg` | `#fcfcfc` |
| Alternate rows | `--breeze-view-alt` | `#eff0f1` |
| Text / inactive text | `--breeze-text` / `--breeze-text-inactive` | `#232629` / `#7f8c8d` |
| Selection background / ink | `--breeze-selection-bg` / `-ink` | `#3daee9` / `#fcfcfc` |
| Focus / hover decoration | `--breeze-focus` / `--breeze-hover` | `#3daee9` / `#93cee9` |
| Checkbox/radio outline (unchecked) | `--breeze-check-border` | `#757778` |
| Inline message (info) | `--breeze-msg-info-bg` / `-border` | `#cbe3f0` / `#6db7dd` |
| Panel (complementary) | `--breeze-comp-bg` / `-ink` | `#31363b` / `#eff0f1` |
| Breeze Dark window / view | (dark theme) | `#31363b` / `#232629` |

**How depth works:** Breeze is not flat and not bevelled. A raised control has a **1px mid-gray border, a 3px radius, a faint vertical gradient of about 3% and a 1px soft line underneath** (`--breeze-shadow-ctl`). Pressed, checked or open controls fill with a **Hover Blue gradient** under a Plasma Blue border. Hover changes only the border, to Hover Blue. Sunken areas such as lists, fields and tab pages are flat fills inside a 1px frame. Window and menu shadows are black, centred horizontally and pushed down: **48px for windows and 20px for menus and tooltips**, and shadows inside an app stay at 20px or less (Elevation page).

## Layout & spacing

- **Base units (Units and Measurements):** gridUnit `18px` is the height of one line of text and is used to size elements. smallSpacing `4px` and largeSpacing `8px` are used for padding and margins. When you need more space, use multiples of these.
- **Minimum paddings (Metrics and Placement):** use at least smallSpacing inside controls and at least 2 × smallSpacing (`8px`) inside group boxes and tab pages. Related items inside a group are `8px` apart. A label and its item are `4px` apart. Controls of the same or a different type sit `4px` apart. Unrelated controls are **≥ 12px** apart. Groups of options are separated by an **18px spacer**.
- **Minimum sizes:** icons 16×16. Buttons 72×32, or 96px wide when they carry a text label. Line edits and combo boxes ≥ 80×32. Checkboxes and radios with their label ≥ 80×24. Group boxes and tree views ≥ 120×96.
- **Window anatomy (demo):** a 30px titlebar, a 26px menu bar, a 40px toolbar, then `.breeze-split` with a 260px Paper White sidebar and a Cardboard Gray page padded 12/18px, then a 26px status bar. Below the window sits the 44px panel. The window is capped at `1120px`, in the spirit of the guide's advice not to go past roughly 920×690 for dialogs.
- **Form layout:** on the desktop, labels sit **right-aligned to the left of their fields and end with a colon**, so the whole form looks centred. The form is placed at the top centre of the page (`.breeze-form`, max 640px). On narrow screens, labels move above the fields and align left.
- **Title-bar vs heading rule (unambiguous):** the window caption ("Page — App") and the light-gray toolbar title are **decoration**, so they are `<span>`s and the toolbar title is `aria-hidden`. Each page's real heading is a single `<h1>` inside `.breeze-page`: `.breeze-hero__title` on the overview and `.breeze-page__title` everywhere else. Section headings inside a page are `<h2>`.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Desktop + window | Geometric dark wallpaper; window with a 48px black shadow and square bottom corners | `.is-inactive` makes the titlebar light gray | `.breeze-desktop`, `.breeze-window` |
| Titlebar | Slate gradient, app icon on the left, centred caption, round `?` `˅` `˄` buttons, close drawn as a filled light disc with a dark × | Hover fills the disc; close turns Icon Red | `.breeze-titlebar`, `__icon`, `__title`, `__buttons`, `__btn`, `__btn--close` |
| Menu bar + menu | Plain text items. Popup is Paper White with a 1px border, a 20px shadow, an icon column, shortcuts on the right and 1px separators | The open title and the hovered item fill Plasma Blue with white text; disabled items are inactive gray | `.breeze-menubar`, `__item`, `__btn`, `.breeze-menu`, `__item`, `__shortcut`, `__sep`, `__check` |
| Toolbar + tool button | Flat; 22px icon **beside** text; separators between groups | Hover gives a Hover Blue border and a tint; pressed/checked gives a blue gradient | `.breeze-toolbar`, `__title`, `__sep`, `__spacer`, `.breeze-toolbutton`, `--icon`, `--drawer`, `__label` |
| Sidebar (page row) | Paper White list, bold section headers, 22px mono icons, 36px rows | `aria-current="page"` fills Plasma Blue | `.breeze-sidebar`, `__head`, `__section`, `__list`, `__item` |
| Push button | 32px tall, ≥ 96px wide, gradient face, 1px border, 3px radius | Hover: blue border. Focus: blue frame. Pressed: blue fill. Disabled: gray text | `.breeze-btn`, `--default`, `--accent` |
| Button box | Right-aligned; Reset/Defaults pushed to the far left | — | `.breeze-buttons`, `--start`, `__left` |
| Line edit / text edit / date | Paper White, 1px light border, 32px | Hover: Hover Blue. Focus: 2px Plasma Blue. Invalid: Icon Red | `.breeze-field` (also on `input[type=date|time|datetime-local]`, `textarea`) |
| Combo box | Button face with a thin chevron at the right | Same as button | `.breeze-combo` |
| Checkbox | 16px square, 2px radius, `#757778` outline | Checked: blue outline + 10px blue square. Mixed: blue bar | `.breeze-check` |
| Radio button | 16px circle | Checked: blue ring + 9px blue dot | `.breeze-radio` |
| Switch | Pill switch. **Mobile/touch only** (the guide forbids it on desktop) | Checked turns blue | `.breeze-switch` |
| Slider | 6px rounded groove, round button-face handle | Hover: blue handle border | `.breeze-slider` |
| Group box | 1px frame, lighter fill, caption **centred inside the top** | — | `.breeze-groupbox` (`<fieldset>` + `<legend>`), `.breeze-frame` |
| Tabs | North only, text only, not stretched. Inactive tabs are darker `#d7dadd`; the active tab joins the frame | Arrow keys, Home and End | `.breeze-tabs`, `.breeze-tab`, `.breeze-tabpanel` |
| List view / table | Paper White in a 1px frame, rows with separators, table headers with a button gradient, zebra rows | Selected row fills Plasma Blue | `.breeze-list`, `__item`, `__text`, `__sub`, `--selectable`; `.breeze-table-wrap`, `.breeze-table` |
| Inline message | Pale tinted bar with a 1px coloured border, icon, text, optional buttons and close | info / `--error` / `--ok` / `--warn` | `.breeze-message`, `__icon`, `__text`, `__actions`, `__close` |
| Card | Kirigami card: banner with the title over the image, body, action strip | — | `.breeze-cards`, `.breeze-card`, `__banner`, `__banner-title`, `__body`, `__title`, `__actions` |
| Dialog | `<dialog>` with its own decorated titlebar, 48px icon, Header 3 heading, button box | Esc closes; focus starts on the confirm button | `.breeze-dialog`, `__body`, `__icon`, `__heading`, `__footer` |
| Status bar / footer | 26px strip with a top separator, muted text, vertical separators | — | `.breeze-statusbar`, `__sep` |
| Plasma panel | 44px Charcoal bar: launcher grid, task buttons (icon + title, 3px line underneath), tray, two-line clock | The active task gets a lighter fill and a full-width blue line | `.breeze-panel`, `__launcher`, `__tasks`, `__task`, `.is-active`, `__tray`, `__tray-btn`, `__clock` |
| Global drawer (mobile) | Below 760px the sidebar slides in from the left over a scrim and gets a close button | Esc or a tap on the scrim closes it | `.breeze-sidebar.is-open`, `.breeze-scrim`, `.breeze-drawer__close`, `.breeze-toolbutton--drawer` |
| Scrollbars | Thin rounded groove; Alternate Gray slider that turns Plasma Blue on hover | — | automatic inside `.breeze` |
| Icons | Original monochrome line glyphs: 1–1.2px strokes, `currentColor`, 16px in menus and buttons, 22px in toolbars and lists | Selected rows invert them to white | inline `<svg><use>` |

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` (`stack`, `two-col`, `wall-art*`, `grade`, `section-title`) are page layout only.

| Class | Minimal markup |
|---|---|
| `.breeze`, `.breeze-desktop`, `.breeze-window` | `<body class="breeze"><div class="breeze-desktop"><div class="breeze-window">…</div></div><div class="breeze-panel">…</div></body>` |
| `.breeze-titlebar` | `<div class="breeze-titlebar"><span class="breeze-titlebar__icon"><svg>…</svg></span><span class="breeze-titlebar__title">Page — App</span><span class="breeze-titlebar__buttons"><span class="breeze-titlebar__btn">…</span><span class="breeze-titlebar__btn breeze-titlebar__btn--close">…</span></span></div>` |
| `.breeze-menubar`, `.breeze-menu` | `<nav class="breeze-menubar"><div class="breeze-menubar__item"><button class="breeze-menubar__btn" aria-expanded="false" aria-controls="m">File</button><div class="breeze-menu" id="m" role="menu" hidden><button class="breeze-menu__item" role="menuitem"><svg>…</svg><span>Print…</span><span class="breeze-menu__shortcut">Ctrl+P</span></button><div class="breeze-menu__sep"></div></div></div></nav>` |
| `.breeze-menu__check` | `<button class="breeze-menu__item" role="menuitemradio" aria-checked="true"><span class="breeze-menu__check"></span><span>Breeze Colors</span><span></span></button>` |
| `.breeze-menu__arrow`, `.breeze-menu--static`, `.is-active` | `<button class="breeze-menu__item is-active" role="menuitem" aria-haspopup="true"><svg>…</svg><span>Export</span><span class="breeze-menu__arrow"></span></button>` (submenu arrow; `.is-active` = highlighted row) · `<div class="breeze-menu breeze-menu--static" role="listbox">…</div>` (a menu or combo popup drawn open in flow) |
| `.breeze-toolbar`, `.breeze-toolbutton` | `<div class="breeze-toolbar" role="toolbar"><button class="breeze-toolbutton breeze-toolbutton--icon breeze-toolbutton--drawer" aria-label="Open menu">…</button><span class="breeze-toolbar__title" aria-hidden="true">App</span><span class="breeze-toolbar__spacer"></span><button class="breeze-toolbutton"><svg>…</svg><span class="breeze-toolbutton__label">Book</span></button><span class="breeze-toolbar__sep"></span></div>` |
| `.breeze-split`, `.breeze-sidebar`, `.breeze-page` | `<div class="breeze-split"><nav class="breeze-sidebar" id="sb"><div class="breeze-sidebar__head"><button class="breeze-toolbutton breeze-toolbutton--icon breeze-drawer__close">…</button><input class="breeze-field" type="search"></div><p class="breeze-sidebar__section">Group</p><ul class="breeze-sidebar__list"><li><a class="breeze-sidebar__item" aria-current="page" href="#p"><svg>…</svg>Page</a></li></ul></nav><div class="breeze-scrim" hidden></div><main><section class="breeze-page" id="p"><h1 class="breeze-page__title">Page</h1>…</section></main></div>` |
| `.breeze-btn`, `.breeze-buttons` | `<div class="breeze-buttons"><button class="breeze-btn breeze-buttons__left">Reset</button><button class="breeze-btn">Cancel</button><button class="breeze-btn breeze-btn--default">Send Request</button></div>` *(right-aligned by default; `--start` aligns left)* |
| `.breeze-field`, `.breeze-combo` | `<input class="breeze-field" type="email">` · `<input class="breeze-field" type="date">` · `<textarea class="breeze-field"></textarea>` · `<select class="breeze-combo">…</select>` |
| `.breeze-check`, `.breeze-radio`, `.breeze-option`, `.breeze-options` | `<div class="breeze-options" role="group"><label class="breeze-option"><input class="breeze-check" type="checkbox"><span>Rent shoes</span></label></div>` *(18px gap after the group; `--inline` for a row)* |
| `.breeze-btn--pressed`, `.breeze-check--mixed` | `<button class="breeze-btn breeze-btn--pressed">OK</button>` · `<input class="breeze-check breeze-check--mixed" type="checkbox">` (static states for docs; live ones use `:active` / `:indeterminate`, set via `el.indeterminate = true`) |
| `.breeze-progress` | `<progress class="breeze-progress" max="100" value="40"></progress>` |
| `.breeze-switch`, `.breeze-slider` | `<input class="breeze-switch" type="checkbox">` (touch only) · `<input class="breeze-slider" type="range">` |
| `.breeze-form` | `<form class="breeze-form"><p class="breeze-legend">Fields marked <span class="breeze-req">*</span> are required.</p><div class="breeze-form__row"><label class="breeze-form__label" for="n">Name:<span class="breeze-req">*</span></label><div class="breeze-form__control"><input class="breeze-field" id="n" required aria-describedby="n-e"><p class="breeze-error" id="n-e" hidden>Enter your name.</p></div></div><div class="breeze-buttons breeze-form__actions">…</div></form>` *(use `.breeze-form__label--plain` for labels of option groups)* |
| `.breeze-groupbox`, `.breeze-frame` | `<fieldset class="breeze-groupbox"><legend>Opening Hours</legend>…</fieldset>` · `<div class="breeze-frame">…</div>` |
| `.breeze-tabs` | `<div class="breeze-tabs" role="tablist"><button class="breeze-tab" role="tab" aria-selected="true" aria-controls="p1">Day Entry</button></div><div class="breeze-tabpanel" role="tabpanel" id="p1">…</div>` |
| `.breeze-list` | `<ul class="breeze-list"><li class="breeze-list__item"><svg>…</svg><span class="breeze-list__text"><span>Title</span><span class="breeze-list__sub">Detail</span></span></li></ul>` |
| `.breeze-table` | `<div class="breeze-table-wrap"><table class="breeze-table"><thead><tr><th>Grade</th><th class="is-num">Count</th></tr></thead>…</table></div>` |
| `.breeze-message` | `<div class="breeze-message breeze-message--error" role="alert"><svg class="breeze-message__icon">…</svg><span class="breeze-message__text">Text</span><button class="breeze-message__close" aria-label="Dismiss">…</button></div>` |
| `.breeze-card` | `<div class="breeze-cards"><article class="breeze-card"><div class="breeze-card__banner"><span class="breeze-card__banner-title">Title</span></div><div class="breeze-card__body">…</div><div class="breeze-card__actions"><button class="breeze-toolbutton">…</button></div></article></div>` |
| `.breeze-dialog` | `<dialog class="breeze-dialog"><div class="breeze-titlebar">…</div><div class="breeze-dialog__body"><svg class="breeze-dialog__icon">…</svg><div><h2 class="breeze-dialog__heading">Request sent</h2><p>…</p></div></div><form method="dialog" class="breeze-dialog__footer breeze-buttons"><button class="breeze-btn breeze-btn--default">Close</button></form></dialog>` |
| `.breeze-dialog--inline` | `<dialog open class="breeze-dialog breeze-dialog--inline">…</dialog>` (static in-flow dialog for docs) |
| `.breeze-statusbar` | `<footer class="breeze-statusbar"><span>Open now</span><span class="breeze-statusbar__sep"></span><span>© …</span></footer>` |
| `.breeze-panel` | `<div class="breeze-panel"><button class="breeze-panel__launcher">…</button><div class="breeze-panel__tasks"><button class="breeze-panel__task is-active"><svg>…</svg><span>App</span></button></div><div class="breeze-panel__tray"><button class="breeze-panel__tray-btn">…</button><div class="breeze-panel__clock"><span>10:39</span><small>Fri 27 Nov</small></div></div></div>` |
| `.breeze-hero`, `.breeze-kv` | `<div class="breeze-hero"><div><p class="breeze-hero__kicker">Kicker</p><h1 class="breeze-hero__title">Name</h1><p class="breeze-hero__lead">…</p><div class="breeze-hero__actions">…</div></div><fieldset class="breeze-groupbox breeze-hero__facts"><legend>Opening Hours</legend><dl class="breeze-kv"><dt>Monday</dt><dd>10:00 – 23:00</dd></dl></fieldset></div>` |
| `.breeze-pricelist` | `<ul class="breeze-pricelist"><li class="breeze-pricelist__row"><span class="breeze-pricelist__name">Adult</span><span class="breeze-pricelist__price">13.50 €</span><span class="breeze-pricelist__desc">All day.</span></li></ul>` |
| `.breeze-address` | `<address class="breeze-address"><svg>…</svg><span>Street<br>City</span><svg>…</svg><a href="tel:+493415550142">+49 341 555 0142</a></address>` |
| Helpers | `.breeze-h1`–`.breeze-h4`, `.breeze-small`, `.breeze-muted`, `.breeze-skip`, `.breeze-tooltip[data-tip]` |

### Content patterns

- **(a) Key–value rows (`.breeze-kv`):** a two-column grid with **right-aligned muted keys that end in a colon** and plain values. This is the desktop form-label idiom. Put it in a group box. `.is-today` makes a row bold.
- **(b) Price list (`.breeze-pricelist`):** a Paper White view frame with zebra rows. The name (Medium) and price sit on one line, and the description goes below in muted text. **The price stays at Body size (10pt) and is never set smaller.**
- **(c) Hero (`.breeze-hero`):** the `<h1>` sits in the page body at 30pt Light, with the lead text and buttons under it. A group box of facts (opening hours) sits to the right. Below 760px the grid stacks so the facts come straight after the headline and buttons, ahead of every later section.
- **(d) Address (`.breeze-address`):** a semantic `<address>` inside a group box on the Contact page. Each line has a 22px line icon. `tel:` and `mailto:` links show the full, selectable number or address in link blue.
- **(e) Required fields and validation:** a red `*` after the label, native `required` (use `aria-required` only on custom widgets), and a centred legend line. On submit, invalid fields get `aria-invalid="true"` (Icon Red border) and an inline `.breeze-error` line linked through `aria-describedby`. An **error inline message** above the form summarises the problem, and focus moves to the first bad field.
- **(f) Option groups (`.breeze-options`):** smallSpacing (`4px`) between options and the guide's **18px spacer** before the next field. CSS enforces this, so the gap is never zero.
- **Footer:** the window's **status bar** acts as the footer. It is a thin strip of muted Body text with vertical separators for status, address and attribution. There is no big colourful site footer.

## Voice & copy

- **Capitalisation scope:** use **Title Capitalization** for window and dialog titles, tab, group box and list headers, menu titles, menu items and push buttons ("Book a Course", "Print Price List…"). Leave articles, coordinating conjunctions and prepositions shorter than five letters in lowercase. Use **sentence case** for checkbox and radio labels, form labels left of controls ("Email address:"), placeholders, tooltips, descriptions and body text. Page headings in this skill follow the title rule because they act as window and section titles.
- **Ellipsis scope:** end a **button or menu item** with "…" only when the command needs more input before it can finish (it opens a dialog or form): "Book a Course…", "Print Price List…". In-page navigation links, tabs and sidebar items never take an ellipsis. "Book a Course" in the sidebar has none.
- **Buttons** start with an imperative verb and have no closing punctuation ("Send Request", "See Prices"). Use the same label for the same action everywhere. Don't put icons on confirmation buttons such as OK, Apply and Cancel.
- **Menus:** items that perform actions start with a verb. Complementary pairs use matching verbs (Show/Hide, Add/Remove). Keep 12 items or fewer per level, in groups of seven or fewer with separators between them.
- **Tabs:** short noun phrases without punctuation that match the content ("Day Entry", "Membership").
- **Dialogs:** title a dialog the user opened after its command. Title one the system raised after the app. Don't use the title to explain the dialog.
- Write acronyms in capitals (URL, PDF) and "Internet" with a capital I. Avoid long blocks of static explanatory text. If you feel you need one, the UI is too complex.

## Interaction principles

- **Simple by default, powerful when needed** (the HIG's design vision): show the common actions in the toolbar and keep everything else in menus or the drawer.
- **Toolbars hold frequent actions only:** separate them into groups once there are more than five, use at most three sections, and show both icon and text. Don't simulate a ribbon.
- **Use a menu bar on complex desktop apps.** Never put one in dialogs or on narrow/mobile layouts, where the **global drawer** takes over, opened by the hamburger or a swipe and closed by the scrim or Esc.
- **Pick the right control:** checkboxes for independent positive options (never double negatives), radios or a combo box for exclusive choices, tabs for ≤ 7 peer pages (never nested, never vertical), and a list or sidebar when there are more pages.
- **Dialogs are rare and focused:** never scroll inside one or stack them, keep at least a third of the dialog empty, focus the confirm button (or Cancel when the action is destructive), and always give a clear way out.
- **Prefer inline messages** over dialogs for information that doesn't block the user.
- **Disable, don't hide:** dim toolbar buttons and menu items that don't apply. Disable the controls inside a group box rather than the box itself.
- **Respect the user's settings:** fonts and colour schemes belong to the user, so build everything from the tokens and relative units.

## Adapting to a modern website

- **Where the web differs:** a desktop window has no scrolling page. Here the whole desktop scrolls inside the browser and the panel is `position: sticky` at the bottom. Breeze already has hover feedback (blue borders), so no hover state is invented. The titlebar buttons are drawn but do nothing (`aria-hidden`).
- **Responsive (< 760px):** Kirigami's convergent layout. The titlebar and menu bar disappear, the toolbar gets a hamburger and shows icon-only actions, the sidebar becomes the global drawer with a scrim, forms put labels above fields, controls grow to 40px, inputs use 16px text so iOS doesn't zoom, and the panel keeps only icons.
- **Accessibility:** Shade Black on Cardboard Gray is 13:1. Breeze's white-on-Plasma-Blue selection is only 2.4:1. It is kept for fidelity on short labels (the selected sidebar item, the highlighted menu row), but never put essential body text on it. Set `--breeze-selection-ink: #232629` when you need strict AA. Links use a slightly darkened Abyss Blue (`#1f6fa3`, 4.8:1 on Cardboard Gray). `--breeze-text-inactive` `#7f8c8d` is reserved for large or decorative text and placeholders. Secondary text uses `--breeze-text-muted` `#5d6467` (5.3:1). Errors use the darker `--breeze-negative-ink`. Focus is always a visible Plasma Blue frame. `prefers-reduced-motion` turns off transitions.
- **Use real semantics:** `<nav>`, `<main>`, `<fieldset>`/`<legend>` for group boxes, `<dialog>`, tablist/tab/tabpanel roles, and `aria-current` in the sidebar.
- **How much to apply:** for a full "app" feel, use the whole window metaphor. For a lighter touch, keep the Cardboard/Paper surfaces, Breeze controls, the sidebar list and the status-bar footer, and drop the desktop, titlebar and panel.

## Common mistakes

| Mistake | Fix |
|---|---|
| A flat modern page tinted `#3daee9` | Build the window: slate titlebar, menu bar, icon-beside-text toolbar, Paper White sidebar, Cardboard page, status bar |
| Flat, borderless buttons | Breeze buttons are raised: 1px gray border, faint gradient, 1px line underneath, 3px radius. Only toolbar buttons are flat |
| Blue-filled primary buttons everywhere | Push buttons stay gray. The default action only gets a blue border. Save blue fills for selection, checked and pressed states |
| Checkmark glyphs in checkboxes | A Breeze checkbox shows a **solid blue square** inside a blue outline. Radios show a blue dot inside a blue ring |
| Bold headings and labels | Headings are Regular, labels are never bold, and very large display text uses Light |
| Tabs that fill the width, carry icons or sit on the side | Tabs go North only, text only, at natural width, with darker inactive tabs and a frame that joins the active one |
| Left-aligned labels stacked over fields on desktop | Right-align labels with a colon to the left of the fields, and centre the form block |
| Group box caption on the border, as in Windows | Centre the caption inside the top of the frame |
| Switches on the desktop | Use checkboxes on desktop. `.breeze-switch` is for touch layouts only |
| Icons on OK/Cancel | No icons on confirmation buttons. Toolbar buttons always have icons |
| Coloured, glossy icons in toolbars and menus | Use monochrome line glyphs in Shade Black that turn white on blue selection |
| KDE gear logo in the launcher | Use a generic grid glyph. Never reuse the KDE logo or Breeze icon files |

## Legal

This skill paraphrases the KDE Human Interface Guidelines in its own words and does not reproduce their text. Breeze palette values are used as colour facts. Do not ship the KDE logo, the Plasma or Breeze wallpapers or Breeze icon files. Every glyph in `example.html` is an original drawing. Noto Sans (SIL OFL) and Hack (MIT) are freely licensed. Describe work as "inspired by KDE Plasma Breeze" and never imply affiliation with or endorsement by KDE e.V. KDE® and Plasma are trademarks of KDE e.V.
