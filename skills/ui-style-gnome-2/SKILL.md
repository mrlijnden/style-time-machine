---
name: ui-style-gnome-2
description: Use when styling, theming or branding a website/app to look like GNOME 2 (GNOME desktop on Linux/Unix, 2002–2004, HIG 1.0 era) — e.g. "GNOME 2 look", "GTK2 default theme", "early-2000s Linux desktop", "Applications / Actions panel menu", "Crux blue title bar", "bold group headings with indented controls", "retro GNOME look".
---

# GNOME 2 (GNOME HIG 1.0, 2002)

## Overview

The GNOME 2.0 desktop as drawn in the first GNOME Human Interface Guidelines: flat light-grey `#D6D6D6` GTK2 widgets edged by crisp 2px bevels (white top-left, `#969696` + black bottom-right), a Crux window frame with a **navy title tab that breaks into a pixel staircase** before a grey gradient, a **top panel with Applications and Actions menus** and a bottom panel with a window list, and the HIG's signature dialog layout: **no frames — bold group headings, members indented 12px, 6/12/18px spacing**, buttons bottom-right with the affirmative action last. Alerts have no title text: icon left, bold larger primary sentence, plain secondary text.
Source: [GNOME Human Interface Guidelines 1.0 (2002)](https://aresluna.org/ui-style-guides/GNOME/GNOME%20Human%20Interface%20Guidelines%20(1.0,%202002).pdf) on aresluna.org (2.0, 2004, used only to fill gaps).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/gnome-2/`) — every style skill ships files with these names.
2. Link `tokens.css`, then `components.css`. No web fonts are loaded: the font stack uses DejaVu Sans / Bitstream Vera Sans / Verdana, which are free or already on the system.
3. Put `class="gnome"` on `<body>`. Light only (`color-scheme: light`); GNOME 2 shipped no dark default.
4. For the full desktop metaphor wrap the page in `.gnome-desktop` with a `.gnome-panel--top`, a `.gnome-desktop__stage` holding one or more `.gnome-window`s, and a `.gnome-panel--bottom`. For a lighter touch, use just one `.gnome-window` on a grey or blue page.
5. Read `example.html` for markup patterns (menus, notebook, tree list, form validation, alerts) before building.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--gnome-bg` | `#d6d6d6` | Window/dialog/panel surface (measured, figs 3.7, 3.8, 6.23) |
| `--gnome-base` | `#ffffff` | Entries, lists, text views |
| `--gnome-light` / `--gnome-mid` / `--gnome-dark` | `#fff` / `#969696` / `#000` | The 2px bevel trio |
| `--gnome-tab-inactive` | `#c3c3c3` | Unselected tabs, pressed buttons, scrollbar trough |
| `--gnome-prelight` | `#eaeaea` | Hovered menu item / button |
| `--gnome-row-alt` | `#eeeeee` | Alternating list rows (fig 6.21) |
| `--gnome-sel` | `#4b6983` | Focused selection = palette "Blue Dark" (Table 8.1) |
| `--gnome-sel-unfocused` | `#bcd2ee` | List selection without focus (figs 6.18, 6.21) |
| `--gnome-frame-hi/mid/lo` | `#4242b5` / `#000096` / `#00006b` | Crux active frame + title tab |
| `--gnome-progress` | `#000096` | Segmented progress blocks (fig 6.28) |
| `--gnome-font` | DejaVu Sans, Vera, Verdana… | "Sans 10" substitute, `13px` |
| `--gnome-space-1/2/3` | `6px` / `12px` / `18px` | Stated HIG spacing increments |
| `--gnome-title-h` | `24px` | Title bar height (measured) |
| `--gnome-radius` | `0` | Everything square |

## Typography

- **Original:** the user's theme font, typically "Sans 10" (Helvetica-like at the time, later Bitstream Vera Sans). The HIG forbids hard-coding fonts: use the theme font and relative sizes, and no more than two or three sizes/styles per window.
- **Web substitute:** `"DejaVu Sans", "Bitstream Vera Sans", Verdana, "Luxi Sans", Tahoma, sans-serif` — wide, open, low-contrast humanist sans like the guide's screenshots. Monospace: DejaVu Sans Mono.
- **Roles:**
  - Title bar, menus, buttons, labels, body: `13px` regular.
  - Group headings ("Category 1", "Printer"): `13px` **bold**, no larger.
  - Alert primary text: bold, one step larger (`16px`) — pango `size="larger"`.
  - Page `<h1>` (web addition): `20px` bold in the window body.
  - Hints / footer: `12px`.
- Insensitive text is `#757575` with a 1px white emboss (`text-shadow: 1px 1px 0 #fff`).
- Mnemonics: underline one letter of each label (`.gnome-mnemonic`).

## Colour

| Role | Value |
|---|---|
| Surface | `#d6d6d6` |
| Text | `#000000` |
| Entry / list base | `#ffffff`, alternate rows `#eeeeee` |
| Bevel highlight / shadow / outer shadow | `#ffffff` / `#969696` / `#000000` |
| Pressed / inactive tab / trough | `#c3c3c3` |
| Hover (prelight) | `#eaeaea`, menu-item inner shadow `#a4a4a4` |
| Selection | `#4b6983` + white text (focused); `#bcd2ee` + black (unfocused) |
| Active frame | `#4242b5` → `#000096` → `#00006b` (3 steps) inside 1px black |
| Insensitive | `#757575` + white emboss |
| Error text | `#990000` (palette Accent Red Dark) |
| Desktop | `#7590ae` → `#314e6c` (palette Blue Medium → Blue Shadow) |

The HIG publishes a 32-colour palette (Table 8.1: Basic 3D, Green, Red, Purple, Blue, Face Skin, Accent Red/Yellow/Green, each in highlight/medium/dark/shadow). Pick any extra colour from it and lighten/darken as the guide allows.

**Bevels** (all as inset box-shadows, never `border-style: outset`):
- *Raised* (buttons, panels, menus, tabs): 1px white top/left; bottom/right 1px `#969696` inside 1px black.
- *Sunken* (entries, lists, check boxes): top/left 1px `#969696` outside 1px black; bottom/right 1px white outside 1px `#d6d6d6`.
- *Thin sunken* (status-bar cells, progress trough): 1px `#969696` / 1px white.
- *Etched* (separators, deprecated frames): `#969696` + white line pair.

## Layout & spacing

Stated in HIG 1.0, ch. 8 §2 and ch. 3 §4.3:
- 12px between window edge and content (`.gnome-window__body`).
- 12px between a label and its control; 6px between a check box/radio and its label.
- 6px increments everywhere; 18px between groups (`.gnome-group`, `.gnome-options`).
- Indent group members 12px under a bold heading (`.gnome-group__body`); **frames with borders are deprecated**.
- Labels left-aligned, end with a colon; right-align only when label lengths differ wildly. Property-style key–value pairs use bold right-aligned labels (fig 3.7).
- Buttons: 12px padding either side of the label; in a group all buttons share the widest width (`min-width: 85px` approximates this); 6px apart; flush 12px from the window's bottom-right.
- Alerts: 12px border and icon–text gap; icon top aligned with primary text; one blank line under primary and secondary text (24px in Glade).
- Windows no more than ~1.6:1 in either direction.
- Title bar 24px; panels ~26px; controls ~25px tall; entries ~23px.

**Heading rule:** the window title bar is decoration naming the window (application or document name, header capitalisation) and is a `<span>`. The page's single `<h1>` is the first heading inside the primary window's body. Group titles are `<h2>` or `<legend>` styled as bold 13px.

## Components

| Component | Look & states | Class |
|---|---|---|
| Desktop | Blue gradient, top + bottom panels | `.gnome-desktop`, `__stage`, `__stage--split` |
| Panel | Raised grey strip, dotted handles, Applications/Actions menu titles (prelit raised when open), launchers raise on hover, clock | `.gnome-panel`, `--top`, `--bottom`, `__handle`, `__menu`, `__menu-title`, `__launcher`, `__sep`, `__spacer`, `__clock` |
| Window list | Raised task buttons; the active window's button is sunken `#c3c3c3` (`aria-pressed`) | `.gnome-tasklist`, `.gnome-task` |
| Workspace switcher | Sunken 4-cell grid, current cell `#4b6983` | `.gnome-workspaces` |
| Window | 1px black outline, 3-step blue left+bottom frame, grey right; `.is-inactive` turns frame/title grey | `.gnome-window`, `--narrow`, `.is-inactive` |
| Title bar | Grey gradient; navy tab with white title text ending in a pixel staircase; blue window-menu square left; min/max/close squares right | `__titlebar`, `__title`, `__title-text`, `__menu-btn`, `__controls`, `__control` |
| Menubar | Flat grey, items prelight raised `#eaeaea` when open | `.gnome-menubar`, `__item` |
| Menu | Raised 2px box, 22px rows, icon column, accelerators right, ▸ for submenus, etched separators, check/radio items, insensitive items embossed | `.gnome-menu`, `--sub`, `__item`, `__icon`, `__label`, `__accel`, `__arrow`, `__sep` |
| Toolbar | Dotted handle, flat icon-over-label buttons that raise on hover and sink when current | `.gnome-toolbar`, `__handle`, `__btn`, `__sep` |
| Button | Raised grey, icon + label; hover `#eaeaea`; pressed sunken `#c3c3c3`; focus = dotted rectangle inside; insensitive embossed | `.gnome-btn`, `--small` |
| Default button | Extra black 1px ring outside a 1px gap | `.gnome-btn--default` |
| Button box | Right-aligned, 6px gaps, affirmative last; Help goes far left | `.gnome-buttons`, `--start`, `__help`, `.gnome-action-area` |
| Toggle buttons | `.gnome-btn` with `aria-pressed` | `.gnome-toggles` |
| Entry | White, sunken; covers text/email/tel/number/search/date/time/datetime-local and textarea; invalid = pale red + red bevel | `.gnome-entry` |
| Spin box | Entry + two stacked raised arrow buttons | `.gnome-spin`, `__arrows` |
| Option menu | Raised button with etched divider and ⇕ indicator (a styled `<select>`) | `.gnome-option` |
| Combo box | Entry + raised ▾ button | `.gnome-combo`, `__btn` |
| Check box / radio | 13px sunken white well, black tick / dot; label 6px right | `.gnome-check`, `.gnome-radio` |
| Group | Bold heading, 12px indented body, 18px after | `.gnome-group`, `__title`, `__body`; legacy `.gnome-frame` |
| Notebook | Inactive tabs `#c3c3c3`, selected tab taller, same grey as page and joined to it | `.gnome-tabs`, `.gnome-tab`, `.gnome-tabpanel` |
| List / tree | Sunken white well, raised column headers with sort triangle, zebra rows, blue selection, outline expanders | `.gnome-list-wrap`, `.gnome-list`, `__num`, `.gnome-expander` |
| Progress | Thin sunken trough, navy blocks | `.gnome-progress`, `__bar` |
| Status bar | Thin-sunken cells + diagonal resize grip | `.gnome-statusbar`, `__cell`, `__cell--grow`, `__grip` |
| Tooltip | Pale yellow, 1px black | `.gnome-tooltip` |
| Alert | Window with empty title bar; 48px icon, bold primary, secondary, buttons bottom-right | `dialog.gnome-alert`, `__titlebar`, `__body`, `__icon`, `__primary`, `__secondary` |
| Dialog | Ordinary titled window in `<dialog>` | `dialog.gnome-dialog` |
| Scrollbars | `#c3c3c3` trough, raised thumb and arrow steppers (WebKit; Firefox gets colours only) | automatic under `.gnome` |
| Mobile nav | Toolbar buttons become a wrapping grid; panel launchers hide; menus keep working | built into `.gnome-toolbar` |
| Icons | Original 24/48px SVGs: soft gradients from the palette, dark outlines, a light drop shadow | inline `<svg>` |

### Markup cheatsheet

Unprefixed classes in `example.html` are page layout only.

| Class | Minimal markup |
|---|---|
| `.gnome-desktop` | `<body class="gnome"><div class="gnome-desktop"><header class="gnome-panel gnome-panel--top">…</header><main class="gnome-desktop__stage">…</main><footer class="gnome-panel gnome-panel--bottom">…</footer></div></body>` |
| `.gnome-panel__menu` | `<nav class="gnome-panel__menu"><button class="gnome-panel__menu-title" aria-haspopup="true" aria-expanded="false" aria-controls="m"><svg>…</svg><span>Applications</span></button><ul class="gnome-menu" id="m" role="menu" hidden>…</ul></nav>` |
| `.gnome-panel__launcher`, `__clock`, `__sep`, `__spacer`, `__handle` | `<span class="gnome-panel__handle"></span>` · `<span class="gnome-panel__sep gnome-panel__sep--wide"></span>` (`--wide` hides on phones) · `<a class="gnome-panel__launcher" href="#"><svg>…</svg><span class="sr-only">Home</span></a>` · `<span class="gnome-panel__spacer"></span>` · `<span class="gnome-panel__clock">Sat 14:00</span>` |
| `.gnome-tasklist` | `<div class="gnome-tasklist"><button class="gnome-task" aria-pressed="true"><svg>…</svg><span>Fennel &amp; Thyme</span></button></div>` |
| `.gnome-workspaces` | `<div class="gnome-workspaces"><button aria-current="true" aria-label="Workspace 1"></button>…</div>` |
| `.gnome-window` | `<section class="gnome-window"><div class="gnome-window__titlebar"><span class="gnome-window__title"><button class="gnome-window__menu-btn" aria-label="Window menu"></button><span class="gnome-window__title-text">Name</span></span><span class="gnome-window__controls"><button class="gnome-window__control" aria-label="Close"><svg>…</svg></button></span></div><div class="gnome-window__body">…</div></section>` (add `.is-inactive` for unfocused, `.gnome-window--narrow` for a 520px dialog-width window; `.gnome-desktop__stage--split` puts a narrow window beside the main one at ≥1200px) |
| `.gnome-menubar` | `<ul class="gnome-menubar" role="menubar"><li role="none"><button class="gnome-menubar__item" aria-haspopup="true" aria-expanded="false" aria-controls="f"><span class="gnome-mnemonic">F</span>ile</button><ul class="gnome-menu" id="f" hidden>…</ul></li></ul>` |
| `.gnome-menu__item` | `<li role="none"><button class="gnome-menu__item" role="menuitem"><span class="gnome-menu__icon"></span><span class="gnome-menu__label">Print…</span><span class="gnome-menu__accel">Ctrl+P</span></button></li>` · `<li class="gnome-menu__sep" role="separator"></li>` · submenu: add `<span class="gnome-menu__arrow"></span>` and a nested `ul.gnome-menu.gnome-menu--sub` |
| `.gnome-toolbar` | `<nav class="gnome-toolbar"><span class="gnome-toolbar__handle"></span><a class="gnome-toolbar__btn" href="#" aria-current="page"><svg>…</svg><span>Seeds</span></a><span class="gnome-toolbar__sep"></span></nav>` |
| `.gnome-btn` | `<button class="gnome-btn"><svg>…</svg>Cancel</button>` · `<button class="gnome-btn gnome-btn--default">OK</button>` |
| `.gnome-buttons` | `<div class="gnome-buttons"><button class="gnome-btn gnome-buttons__help">Help</button><button class="gnome-btn">Cancel</button><button class="gnome-btn gnome-btn--default">Save</button></div>` (right-aligned; `--start` for left) |
| `.gnome-action-area` | `<div class="gnome-action-area"><div class="gnome-buttons">…</div></div>` (etched line above the dialog buttons) |
| `.gnome-group` | `<fieldset class="gnome-group"><legend class="gnome-group__title">Printer</legend><div class="gnome-group__body">…</div></fieldset>` |
| `.gnome-form` | `<div class="gnome-form"><label class="gnome-label" for="n">Name:</label><div class="gnome-field-cell"><input class="gnome-entry" id="n"></div></div>` |
| `.gnome-entry` | `<input class="gnome-entry" type="date">` · `<textarea class="gnome-entry"></textarea>` |
| `.gnome-spin` | `<span class="gnome-spin"><input class="gnome-entry" type="number" min="1" max="6"><span class="gnome-spin__arrows"><button data-step="1"></button><button data-step="-1"></button></span></span>` |
| `.gnome-option`, `.gnome-combo` | `<select class="gnome-option"><option>Landscape</option></select>` · `<div class="gnome-combo"><input class="gnome-entry"><button class="gnome-combo__btn" aria-label="Show list"></button></div>` |
| `.gnome-check`, `.gnome-radio`, `.gnome-options` | `<div class="gnome-options"><label class="gnome-check"><input type="checkbox"><span>Collate copies</span></label></div>` (18px gap after; `--inline` for a row) |
| `.gnome-notebook`, `.gnome-tabs` | `<div class="gnome-notebook"><div class="gnome-tabs" role="tablist"><button class="gnome-tab" role="tab" aria-selected="true"><span>General</span></button></div><div class="gnome-tabpanel" role="tabpanel">…</div></div>` |
| `.gnome-list` | `<div class="gnome-list-wrap"><table class="gnome-list"><thead><tr><th aria-sort="ascending">Name</th></tr></thead><tbody><tr aria-selected="true"><td>…</td></tr></tbody></table></div>` · expander `<button class="gnome-expander" aria-expanded="true"></button>` |
| `.gnome-scale`, `__value` | `<span class="gnome-scale__value" aria-hidden="true">40</span><input class="gnome-scale" type="range" min="0" max="100" value="40" aria-label="Volume">` (sunken trough, raised slider with etched grip line) |
| `.gnome-menu--static` | `<select class="gnome-option">…</select><ul class="gnome-menu gnome-menu--static" role="listbox"><li role="none"><span class="gnome-menu__item" role="option" aria-selected="true"><span class="gnome-menu__label">A4</span></span></li></ul>` (menu in normal flow: an option menu's open list, or a menu shown for documentation) |
| `.gnome-check` mixed | `<label class="gnome-check"><input type="checkbox" aria-checked="mixed"><span>Some</span></label>` (static mixed dash; `:indeterminate` also works) |
| `.gnome-progress` | `<span class="gnome-progress" role="progressbar" aria-valuenow="68"><span class="gnome-progress__bar" style="width:68%"></span></span>` |
| `.gnome-statusbar` | `<div class="gnome-statusbar"><span class="gnome-statusbar__cell gnome-statusbar__cell--grow">Ready</span><span class="gnome-statusbar__grip"></span></div>` |
| `.gnome-sep`, `.gnome-tooltip` | `<hr class="gnome-sep">` · `<span class="gnome-tooltip" role="tooltip">Home</span>` |
| `.gnome-alert` | `<dialog class="gnome-alert"><div class="gnome-window"><div class="gnome-window__titlebar gnome-alert__titlebar"><span class="gnome-window__title"><span class="gnome-window__menu-btn"></span></span></div><div class="gnome-alert__body"><svg class="gnome-alert__icon">…</svg><p class="gnome-alert__primary">…</p><p class="gnome-alert__secondary">…</p><form method="dialog" class="gnome-buttons">…</form></div></div></dialog>` |
| `.gnome-hero` | `<div class="gnome-hero"><div><div class="gnome-hero__head"><svg class="gnome-hero__icon">…</svg><h1 class="gnome-hero__title">Name</h1></div><p class="gnome-hero__lead">…</p></div><aside class="gnome-hero__facts"><h2 class="gnome-group__title">Opening Hours</h2><div class="gnome-group__body"><dl class="gnome-kv">…</dl></div></aside></div>` |
| `.gnome-kv` | `<dl class="gnome-kv"><dt>Saturday</dt><dd>09:00 – 13:00</dd></dl>` (colon added by CSS) |
| `.gnome-pricelist` | `<div class="gnome-list-wrap"><div class="gnome-pricelist__head"><span>Item</span><span>Description</span><span>Price</span></div><ul class="gnome-pricelist"><li class="gnome-pricelist__row"><h3 class="gnome-pricelist__name">Bed</h3><p class="gnome-pricelist__desc">…</p><span class="gnome-pricelist__price">€ 45</span></li></ul></div>` |
| `.gnome-address`, `.gnome-footer` | `<address class="gnome-address"><span>Street 1</span><a href="tel:+3292345678">+32 9 234 56 78</a></address>` · `<footer class="gnome-footer">…</footer>` |
| `.gnome-req`, `.gnome-legend`, `.gnome-error`, `.gnome-hint` | `<p class="gnome-legend">Fields marked <span class="gnome-req">*</span> are required.</p>` · `<input class="gnome-entry" required aria-invalid="true" aria-describedby="e"><p class="gnome-error" id="e">Type an email address.</p>` |
| `.gnome-mnemonic`, `.gnome-skip` | `<span class="gnome-mnemonic">F</span>ile` · `<a class="gnome-skip" href="#main">Skip to content</a>` |

### Content patterns

- **(a) Key–value rows** — `.gnome-kv`: the Properties-window layout, bold right-aligned label + colon, value left, 12px gap, 6px between rows.
- **(b) Price list** — `.gnome-pricelist` inside `.gnome-list-wrap`: a tree-view look with a raised header row and zebra rows; name bold, description, price right-aligned at **body size (13px)**. Below 560px the description drops under the name/price line.
- **(c) Hero** — `.gnome-hero` sits at the top of the primary window body: 48px icon + `<h1>` + lead + buttons on the left, `.gnome-hero__facts` (etched box with a bold heading and `.gnome-kv`) on the right. Below 760px it stacks: headline, lead, then facts, then everything else.
- **(d) Address** — semantic `<address class="gnome-address">` under a bold group heading in a "Visit" tab or the About dialog; `tel:`/`mailto:` links show the full number/address.
- **(e) Required + errors** — a `*` (`.gnome-req`, `aria-hidden`) after the label's colon plus `required`; a `.gnome-legend` line at the top of the form; on error the entry gets `aria-invalid="true"` (pale red well, red bevel) and a `.gnome-error` line (red "!" disc + `#990000` text) linked with `aria-describedby`. On submit, an **error alert** explains what to fix and returns focus to the first invalid field.
- **(f) Option groups** — `.gnome-options` keeps 6px between check boxes/radios and 18px before the next field or group.
- **Footer** — the primary window ends with a status bar (`.gnome-statusbar`) and a small `.gnome-footer` line; the bottom panel is never used for content.

## Voice & copy

- **Capitalisation (Table 8.3):** *Header capitalisation* for window titles, menu titles and items, command buttons, column headings, tab labels, group headings, toolbar labels and web navigation. *Sentence capitalisation* for check-box and radio labels, field labels, dialog/alert messages, tooltips and list items. Page body copy is ordinary sentences.
- **Labels** that precede a control end with a colon (`Email:`), make sense out of context and are never repeated in one window.
- **Ellipsis** (`…`) only on menu items and buttons that open a window needing more input before the action happens (`Request Seeds…`, `Print…`). No ellipsis on commands that act immediately, on alert buttons, or on in-page links.
- **Buttons** are imperative verbs (`Send`, `Request`, `Close without Sending`); `OK` only when a verb phrase would run past three words or for plain acknowledgement.
- **Alert text:** primary = one sentence stating the problem or question (`Send your seed request before closing?`); secondary = consequences and context (`If you close without sending, the details you typed will be lost.`). Alerts have no title.
- **Window titles:** document or application name only; dialogs are named after their command; no version numbers or vendor names.

## Interaction principles

- **Instant apply** in preference/property windows; only a Close button. Use explicit apply (`Cancel` + `OK`) only when changes are slow or must apply together.
- **Default button** = the most likely, non-destructive action; never make a destructive action or `Close` the default.
- **Alert button order:** affirmative bottom-right, `Cancel` immediately left of it, alternates further left, `Help` at bottom-left.
- Alerts only to prevent data loss or for errors the user caused; routine information goes to the status bar.
- **Forgive the user:** offer Cancel on anything they triggered; confirm before discarding typed input.
- **Sensitivity:** disable (grey, embossed) controls that can't be used now instead of hiding them.
- **Keyboard:** every control reachable with Tab, access keys on labels, arrow keys inside menus and tab rows, Escape closes menus and dialogs.
- Don't rely on colour alone: errors carry an icon and text, selection uses a fill and a text colour change.

## Adapting to a modern website

- **Responsive:** below 760px the hero stacks, panel launchers hide and windows fill the width; below 560px forms go to one column (label above field), toolbar buttons become a wrapping grid, and entries use 16px text to stop iOS zooming. Wide lists scroll inside their own sunken well; the page never scrolls sideways.
- **Additions beyond the 2002 desktop:** a visible dotted focus ring on every focusable element (GTK drew one only on buttons and tabs), hover prelight on buttons and links, a skip link, semantic `<dialog>`, `<address>`, `<table>`, and a page `<h1>`. Keep them in the GTK idiom (dotted 1px black, `#eaeaea` prelight).
- **Contrast:** black on `#d6d6d6` is 14.4:1; `#990000` error text on `#d6d6d6` is about 6:1; white on `#4b6983` is 5.8:1. Insensitive `#757575` is decorative only.
- **Motion:** none — GTK2 had no animation; `prefers-reduced-motion` is honoured anyway.
- **How much to apply:** the full desktop (panels + windows) suits a playful small site; for a product site, a single `.gnome-window` with menubar, toolbar, notebook and status bar is enough to read as GNOME 2.

## Common mistakes

| Mistake | Fix |
|---|---|
| Soft modern shadows or rounded corners on buttons | Square corners and the exact 2px bevel: white top-left, `#969696` + black bottom-right |
| Wrapping every group of controls in a bordered box | HIG 1.0 deprecates frames: bold heading, 12px indent, 18px between groups |
| Putting OK on the left or Cancel last | Affirmative action bottom-right, Cancel just left of it, Help bottom-left |
| Giving alerts a title ("Warning") | Leave the title bar empty; the bold primary sentence carries the message |
| Using blue for menu hover | GTK2 default prelights menu items grey `#eaeaea` with a raised bevel; blue is for selected rows and text only |
| A plain dark-blue title bar across the whole width | Navy tab only behind the title text, ending in a pixel staircase, then a grey gradient |
| Pale lavender or Bluecurve-style gradients on buttons | Buttons are flat `#d6d6d6`; only the title bar has a gradient |
| Big, bold section headings | Group headings are bold at body size; only the page `<h1>` is larger |
| Yes/No buttons | Imperative verbs naming the action |
| Ellipsis on every link | Only on commands that open a further dialog |

## Legal

GNOME is a trademark of the GNOME Foundation. This skill paraphrases the HIG in original wording; don't copy guide text. Don't use the GNOME foot logo, distribution logos, the Crux or Bluecurve artwork files, or stock GNOME icons — draw original icons (as `example.html` does). Fonts listed are free (DejaVu/Bitstream Vera) or system fallbacks. Describe work as "inspired by GNOME 2" and never imply endorsement by or affiliation with the GNOME project.
