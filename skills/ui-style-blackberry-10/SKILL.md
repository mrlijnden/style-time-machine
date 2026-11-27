---
name: ui-style-blackberry-10
description: Use when styling, theming or branding a website/app to look like BlackBerry 10 (BlackBerry smartphones, 2013–2015, OS 10.3 refresh) — e.g. "BlackBerry 10 look", "BB10 style", "Cascades UI", "Z10 / Z30 / Passport era", "signature action button", "bottom action bar with a blue circle", "retro BlackBerry look".
---

# BlackBerry 10 (2013–2015)

## Overview

BlackBerry 10 is the touch OS that BlackBerry shipped from 2013 (Z10, Q10) until the Passport and Classic. This skill follows the OS 10.3 "visual refresh" (2014), which flattened everything onto an **all-black or all-white canvas**, used **sharp squares and perfect circles**, and kept colour for things you can act on. Recognisable traits: **a bottom action bar with a raised primary-colour circle (the "signature action") in the middle, Back far left behind a slanted coloured stroke, and a ⋮ action menu far right that slides in from the right**; **a thin primary-colour rule under the title bar and under every list header**; **one app-wide primary colour (Sky Blue `#0092CC` by default)**; and **Slate Pro in light, regular and medium**, with light italic for hint text.
Source: [BlackBerry 10 UI Guidelines (2015) on aresluna.org](https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%2010%20UI%20Guidelines%20(2015).pdf). Lineage: [PlayBook UI Guidelines 2.1 (2012)](https://aresluna.org/ui-style-guides/BlackBerry/BlackBerry%20PlayBook%20Tablet%20UI%20Guidelines%20(2.1,%202012).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into the project **in their own folder** (e.g. `css/blackberry-10/`). Every `ui-style-*` skill uses these same file names, so never put two styles side by side. `tokens.css` already imports Source Sans 3 from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="bb"` on `<body>`. On `<html>` set the theme: nothing or `data-theme="dark"` = dark (default), `data-theme="bright"` = bright. The tokens set `color-scheme` per theme, so date pickers and scroll bars follow. For the primary colour add `data-accent="red|yellow|green"` (omit for Sky Blue), or override `--bb-primary`, `--bb-base`, `--bb-on-base` and the two `--bb-accent-text-*` tokens with a brand colour (see Colour).
4. The action bar is `position: fixed` at the bottom; `.bb` already pads the body so content clears it.
5. **Read `example.html` before building.** It shows every pattern below: title bar + application menu, tab menu (sidebar), action bar with signature action, action menu, dialog, toast, form, price list, key–value rows and the small script for theme, sidebar and menus.

Files: `tokens.css` (all values as `--bb-*`), `components.css` (classes), `example.html` (portfolio demo), `SOURCES.md` (stated vs observed per value).

## Quick reference

| Token | Value | Note |
|---|---|---|
| Design unit | `--bb-du: 4px` (1 du ≈ 0.69 mm; 8–12 device px) | stated unit, web mapping ours |
| Dark canvas / text | `#000` / `#F0F0F0`, `#969696`, `#7D7D7D` | stated |
| Bright canvas / text | `#FFF` / `#323232`, `#646464`, `#828282`→`#767676` | stated (tertiary darkened) |
| Neutrals (primary → base) | dark `#323232 → #282828`; bright `#F0F0F0 → #E6E6E6` | stated |
| Primary colour (→ base) | Sky Blue `#0092CC → #087099` (default) | stated |
| Other presets | Hyper Red `#FF3333→#CC3333`, Sulphur Yellow `#DCD427→#B7B327`, green `#779933→#5C7829` | stated |
| Content-icon colours | positive `#00B800`, attention `#E6B400`, error `#D60000`, info `#00A8DF` | stated |
| Font | Slate Pro light / regular / medium + light italic → **Source Sans 3** | stated / substitute |
| Type scale | 12 · 12 · 14 · **16** · **18** · 20 · 24 · 32 px (xxs … xxl) | stated in px, ÷10×4 |
| Title bar | 48px, `#282828` / `#F5F5F5`, 2px primary rule below | observed, height raised |
| Action bar | 56px, `#282828` / `#F5F5F5`; signature circle 52px, lifted 16px | observed |
| Rows | list / menu rows 44px; touch target ≥ 44px | stated 7.2 mm, adapted |
| Icons | 32px (focal 22) bars & menus, 28 components, 24 small; indicators 20 / 12 | stated in du |
| Radius | 0 (squares) for bars, buttons, fields, dialogs; 50% for circles; 3px check box / toast | observed |
| Hold highlight | 4px primary frame + soft primary fill; 8px frame on release | stated |

## Typography

- **Original:** Slate Pro (Monotype), described as elegant and legible. BB10 uses medium, regular, light and light italic, nothing bolder. Light is used for big text and numbers; medium for title-bar titles, headers, buttons and labels; light italic for hint (placeholder) text.
- **Scale (stated in Z10 pixels, converted at 1 du = 4px):** xx-small 24px → 12, x-small 30 → 12, small 35 → 14, medium 40 → 16, primary 45 → 18, large 50 → 20, x-large 59 → 24, xx-large 79 → 32. xx-small is raised to 12 so nothing on the web is under 12px.
- **Roles:** title bar 18 medium; list primary 18, secondary 14; headers 16 medium (meta 16 regular, secondary colour); action-bar labels 12; buttons and field text 16 (buttons medium); field labels 14 medium; body 16; hero `.bb-display` light, up to 64px; progress labels 12 medium caps.
- **Web font:** **Source Sans 3** (OFL, Google Fonts), already imported. Slate Pro is proprietary; never embed it. Source Sans is the closest free match in feel: a humanist sans with open apertures, slightly narrow proportions and a genuine Light and Light Italic, so the three-weight system and italic hints carry over. It also descends from the same humanist family as Myriad, the PlayBook's font, which gives the right lineage. Differences: Slate's terminals are slightly squarer and its `t`, `y` and `g` simpler. Fallback stack: `"Source Sans Pro", "Segoe UI", "Helvetica Neue", Arial, sans-serif`. Alternatives if Source Sans is unavailable: Fira Sans (more mechanical), PT Sans (narrower).

## Colour

Roles (tokens switch with `data-theme`):

| Role | Dark (default) | Bright |
|---|---|---|
| Canvas | `#000` (pure black, also for OLED) | `#FFF` |
| Text primary / secondary / tertiary | `#F0F0F0` / `#969696` / `#7D7D7D` | `#323232` / `#646464` / `#767676` |
| Bars (title, action) | `#282828` (base neutral) | `#F5F5F5` |
| Surfaces (menus, tab menu, dialog) | `#1E1E1E` | `#F5F5F5` / dialog `#FFF` |
| Buttons, drop-downs | gradient `#3A3A3A → #2C2C2C` | gradient `#F0F0F0 → #E6E6E6`; pressed `#CDCDCD → #C4C4C4` |
| Fields | flat `#1E1E1E` + 1px base line | flat `#F5F5F5` + 1px base line |
| Dividers | `#2C2C2C` over `#141414` (embossed) | `#E6E6E6` |
| Primary as fill / rule | `--bb-primary` | `--bb-primary` |
| Primary as text | `--bb-accent-text` (`#1FA5DC` for Sky) | `--bb-accent-text` (`#087099` for Sky) |
| Text on a primary fill | `--bb-base` fill + `--bb-on-base` | same |
| Error text | `#FF5C5C` | `#C00000` |
| Disabled | 50% opacity (stated for icons) | 50% |

- **One primary colour per app.** OS 10.3 lets an app set a single primary colour; the system derives a darker **base** partner and gradients from it, and colourises every core component (title-bar rule, header rules, check boxes, toggles, sliders, progress, selected rows, the signature circle). Fonts stay black/white. To brand: set `--bb-primary` to the brand colour and `--bb-base` to a slightly darker version of the same hue, then check contrast (below).
- **Primary vs base vs accent-text:** use `--bb-primary` for fills and lines with no text (rules, circle, track fill). Use `--bb-base` + `--bb-on-base` when text sits on the colour (selected tab-menu row, primary button, dialog title). Use `--bb-accent-text` for coloured text (title-bar actions, plain buttons, links). The presets already contain web-safe text variants; for a custom brand colour, pick text variants that reach 4.5:1 on `#282828` (dark) and `#FFF` (bright).
- **Avoid extremes:** the guide warns against primaries that are too dark or too light for a black or white canvas. Sulphur Yellow works only on dark; in bright, the yellow preset swaps to `#949000` / `#6B6800` automatically.
- **No bevels.** Depth comes from two things only: the very faint top-to-bottom gradient on buttons, check boxes and icons (primary → base), and a short soft shadow under the signature circle, menus and dialogs.
- **Choosing a theme:** dark for portfolios, media, photography, night-time or tech products, and anything image-led (the guide calls black the base for OLED phones). Bright for reading-heavy, retail, booking or friendly everyday sites (a bakery, a shop). Pick one and ship it; a theme switch is **optional, never required**, in either direction. If you add one, it lives in the application menu or a settings section, not the action bar. Your primary colour should still pass contrast in both themes in case you add a switch later.

## Layout & spacing

- **Design units:** the guide measures in du (≈ 0.69 mm; 8 px on Z30/Classic, 9 on Q10, 10 on Z10, 12 on Passport). On a phone, 0.69 mm is about 4.4 CSS px (Z10: 10 device px ÷ DPR 2.24 = 4.46). We map **1 du = 4px** for a clean 4px grid; components that must be tappable are rounded up to 44px.
- **Gutters and gaps:** 16px (4 du) side gutter from 375px up; 8px (2 du) between related items; 48px (12 du) between page sections. Content column max 880–1040px.
- **Screen structure:** title bar on top (only when the context isn't obvious), content, **action bar fixed at the bottom**. Put the most common actions in the bottom two thirds of the screen (one-thumb reach).
- **Touch targets:** at least 7.2 mm (101 px on the Z10 ≈ 10 du); on the web ≥ 44×44px. Check boxes and radios make the **whole row and label** the target. The release area may be larger than the visible control.
- **Wide screens (≥1024px):** the tab menu docks on the left as a persistent sidebar under the title bar; the action bar stays at the bottom. Below 1024px the tab menu slides in from the left via the action bar's tab-menu button.
- **Grid views:** image tiles with 4px gutters, label below the image on the bar colour.

## Components

All in `components.css`; put `class="bb"` on `<body>`.

| Component | Look | States | Class |
|---|---|---|---|
| Window / panel → **screen**. There are no windows: a screen is the canvas between title bar and action bar | flat canvas; raised surfaces `#1E1E1E`/`#F5F5F5` | — | `.bb` |
| Title bar → **title bar** (top) | 48px bar, title left (18 medium), optional text actions, 2px primary rule beneath | pressed = primary wash | `.bb-titlebar`, `__title`, `__action`, `--center` |
| Sheet title bar | dismissive action **left** (Cancel), title centred, positive **right** (Save/Send) in primary text, thin separators | positive disabled until valid | `.bb-titlebar--center`, `__action--start`, `__action--end` |
| Menu bar → **action bar** (bottom) | 56px bar; icon over 12px label per action; ≤ 4 items besides the signature (see rule below) | pressed wash; active tab = 3px primary line on top | `.bb-actionbar`, `__start`, `__center`, `__end`, `.bb-action`, `--icon` |
| Signature action | 52px primary circle with white icon, lifted 16px above the bar, label below; centre slot | pressed = base colour, slight shrink | `.bb-signature`, `__circle`, `__label` |
| Back | far-left action with chevron, followed by a slanted 2px primary stroke | — | `.bb-action.bb-actionbar__back` |
| Menu → **action menu** | panel from the right, bottom-anchored rows: icon + label, embossed dividers; app actions first, Delete last | slide-in | `.bb-actionmenu` (`<dialog>`), `__list`, `__item`, `__item--delete`, `__close` |
| Context menu | right-edge icon strip; labels appear when hovered/focused (BB10: drag left) | — | `.bb-contextmenu` + `.bb-actionmenu__item` |
| Application menu | short panel that drops from the top and **pushes the page down**; Help far left, Settings far right, ≤ 5 items | — | `.bb-appmenu`, `__inner` |
| Tabs → **tab menu** (sidebar) / action-bar tabs | sidebar: `#1E1E1E` list, 44px rows, icon + label; selected row filled with base colour | slide-in from left | `.bb-sidebar`, `__list`, `__item`, `.bb-sidebar-toggle`, `.bb-sidebar-scrim` |
| Segmented control | 2–4 equal segments in a bar; selected segment = canvas colour with primary text; primary rule below | pressed wash | `.bb-segmented`, `.bb-segment` (`aria-pressed`) |
| Button | square, faint vertical gradient, 16 medium text, 1px edge | pressed darker gradient; hover (web) slight lighten; disabled 50% | `.bb-btn` |
| Default / primary button | filled base colour, white text (the "primary" appearance) | pressed = primary | `.bb-btn--primary` |
| Plain button | text only in primary text colour | pressed wash | `.bb-btn--plain` |
| Button row | right-aligned, positive action last; add `--start` to left-align | — | `.bb-buttons`, `--start` |
| Text field / area | **flat filled box, no border**, 1px base line; light-italic hint | focus = 2px primary frame; invalid = red frame | `.bb-field` (input, textarea, `input[type=date|time|datetime-local]`) |
| Label / help / error | 14 medium label **above** the field; help and error below | — | `.bb-label`, `.bb-help`, `.bb-error`, `.bb-field-group` |
| Select → **drop-down** | button-like bar, value in medium, chevron right | focus frame | `.bb-dropdown` (or `select.bb-field`) |
| Check box | 24px rounded-square, grey; checked = primary gradient + white tick | disabled 50% | `.bb-check` in `.bb-option` |
| Radio | 24px circle, grey; checked = primary gradient + white dot | — | `.bb-radio` in `.bb-option` |
| Toggle switch | pill track, round white knob marked "O" (off) / "I" (on); on = base colour | focus frame | `.bb-toggle`, `__track` |
| Slider | 4px track, primary fill, white knob with grey halo | — | `.bb-slider` (set `--bb-value: N%`) |
| Progress / activity | 4px primary bar on grey + tiny caps label; paused = amber; activity = grey ring with dark sweep | — | `.bb-progress`, `--paused`, `.bb-progress-label`, `.bb-activity` |
| Dialog | square, title band in base colour, ≤ 2 sentences, 1–4 equal buttons **side by side** | `::backdrop` scrim | `.bb-btn--pressed` | `<button class="bb-btn bb-btn--pressed">Send</button>` (static pressed look for docs; live pressing uses `:active`) |
| `.bb-dropdown-list`, `__item` | `<select class="bb-dropdown">…</select><ul class="bb-dropdown-list" role="listbox"><li class="bb-dropdown-list__item" role="option" aria-selected="true">Cover</li></ul>` (a drop-down drawn expanded; check on the chosen row) |
| `.bb-actionbar--inline`, `.bb-actionmenu--inline`, `.bb-dialog--inline` | `<nav class="bb-actionbar bb-actionbar--inline">…</nav>` / `<dialog open class="bb-actionmenu bb-actionmenu--inline">…</dialog>` / `<dialog open class="bb-dialog bb-dialog--inline">…</dialog>` (in-flow copies for docs; disabled menu row: `<button class="bb-actionmenu__item" disabled>`) |
| `.bb-dialog`, `__title`, `__body`, `__buttons` |
| Toast | dark translucent box, 1px edge, 3px radius, one line; near where the action happened; gone after 3 s | Undo button only for deletions | `.bb-toast`, `--center`, `__action` |
| List | 56px rows, 18 primary + 14 secondary, meta top-right, 1px dividers | touch-and-hold = 4px primary frame + fill | `.bb-list`, `__item`, `__body`, `__primary`, `__secondary`, `__meta` |
| Header | label left (16 medium), optional count right (secondary), 2px primary rule | — | `.bb-header`, `__meta`, `--plain` |
| Divider | 1px line between groups | — | `.bb-divider` |
| Grid view | image tiles, label on bar colour below | hold = 4px primary frame + gradient | `.bb-grid`, `__item`, `__art`, `__label`, `__title`, `__meta` |
| `.bb-grid`, `__item`, `__art`, `__label`, `__title`, `__meta` |
| Scrollbar | thin grey thumb, no track | — | automatic under `.bb` |
| Icons | flat, single colour, faint top-to-bottom gradient; light grey on dark, dark grey on bright; colour only for content icons | disabled 50% | `.bb-icon`, `--m`, `--s`, `.bb-indicator` |
| Mobile navigation | tab-menu button (three-line icon) far left of the action bar opens the sidebar; on ≥1024px it hides | Esc / scrim closes | `.bb-sidebar-toggle` |

**Mapping note:** BB10 has no desktop windows, menu bar or pull-down menus. Map them as: window → screen; title bar → `.bb-titlebar` (top, for context only); menu bar → `.bb-actionbar` (bottom, actions and tabs); pull-down menu → `.bb-actionmenu` (from the right) or `.bb-appmenu` (from the top, app-wide items); tabs → action-bar tabs or the `.bb-sidebar` tab menu.

**Title-bar semantics rule:** the title-bar title names the current screen, so it **is the page's `<h1>`** (`<h1 class="bb-titlebar__title">`). Don't repeat it as a second `<h1>` in the hero; the big hero line is a `<p class="bb-display">`. In-page section headers are `<h2 class="bb-header">`.

**Action-bar layout rule (the one count to follow):** at most **4 items besides the signature action**, and that 4 *includes* Back or the tab-menu button and the ⋮ action-menu button. Far left = Back (or the tab-menu button at the top level of a site); centre = one signature action; far right = ⋮. That leaves room for at most two plain actions between them. Anything else goes in the action menu. Never put Delete in the bar; it goes last in the action menu.

### Markup cheatsheet (the full public API)

Every `bb-*` class used in `example.html`, with minimal markup. Unprefixed classes there are page layout only.

| Class | Minimal markup |
|---|---|
| `.bb` | `<html data-theme="dark"><body class="bb">` (`data-accent="red"` optional) |
| `.bb-skip`, `.bb-visually-hidden` | `<a class="bb-skip" href="#main">Skip to content</a>` |
| `.bb-icon`, `--m`, `--s` | `<svg class="bb-icon" aria-hidden="true"><use href="#i-grid"/></svg>` |
| `.bb-titlebar`, `__title`, `__action` | `<header class="bb-titlebar"><h1 class="bb-titlebar__title">Jane Doe</h1><button class="bb-titlebar__action" aria-label="Settings">…</button></header>` |
| `.bb-titlebar--center`, `__action--start/--end` (sheets) | `<header class="bb-titlebar bb-titlebar--center"><button class="bb-titlebar__action bb-titlebar__action--start">Cancel</button><h1 class="bb-titlebar__title">New contact</h1><button class="bb-titlebar__action bb-titlebar__action--end" disabled>Save</button></header>` |
| `.bb-appmenu`, `__inner` | `<div class="bb-appmenu" id="appmenu" hidden><div class="bb-appmenu__inner">…</div></div>` (toggled by a title-bar button with `aria-expanded`) |
| `.bb-segmented`, `.bb-segment` | `<ul class="bb-segmented"><li><button class="bb-segment" aria-pressed="true">Sky</button></li></ul>` |
| `.bb-sidebar`, `__list`, `__item`, `.bb-sidebar-scrim` | `<nav class="bb-sidebar" id="sidebar"><ul class="bb-sidebar__list"><li><a class="bb-sidebar__item" href="#about" aria-current="true"><svg class="bb-icon">…</svg>About</a></li></ul></nav><div class="bb-sidebar-scrim" hidden></div>` (open: `data-open` on the nav) |
| `.bb-actionbar`, `__start`, `__center`, `__end` | `<nav class="bb-actionbar" aria-label="Actions"><div class="bb-actionbar__start">…</div><div class="bb-actionbar__center">…</div><div class="bb-actionbar__end">…</div></nav>` |
| `.bb-action`, `--icon`, `.bb-sidebar-toggle` | `<a class="bb-action" href="#work"><svg class="bb-icon">…</svg><span>Work</span></a>`; tab: add `aria-current="page"` |
| `.bb-actionbar__back` | `<a class="bb-action bb-actionbar__back" href="../" aria-label="Back to projects"><svg class="bb-icon">…</svg></a>` |
| `.bb-signature`, `__circle`, `__label` | `<a class="bb-signature" href="#contact"><span class="bb-signature__circle"><svg class="bb-icon">…</svg></span><span class="bb-signature__label">Hire me</span></a>` |
| `.bb-actionmenu`, `__list`, `__item`, `__item--delete`, `__close` | `<dialog class="bb-actionmenu" aria-label="More actions"><ul class="bb-actionmenu__list"><li><button class="bb-actionmenu__item"><svg class="bb-icon">…</svg>Share</button></li></ul><form method="dialog"><button class="bb-actionmenu__item bb-actionmenu__close">Close</button></form></dialog>` |
| `.bb-display`, `.bb-text-xxl/-xl/-l/-primary/-s/-xs`, `.bb-text-2/-3`, `.bb-medium`, `.bb-accent`, `.bb-hint` | `<p class="bb-display">One hero line</p>` |
| `.bb-header`, `__meta`, `--plain` | `<h2 class="bb-header">Rates <span class="bb-header__meta">EUR</span></h2>` |
| `.bb-kv` | `<dl class="bb-kv"><div><dt>Based in</dt><dd>Utrecht</dd></div></dl>` |
| `.bb-progress`, `.bb-progress-label` | `<span class="bb-progress-label" id="p">Uploading 2 of 3</span><progress class="bb-progress" max="3" value="2" aria-labelledby="p"></progress>` |
| `.bb-list`, `__item`, `__body`, `__primary`, `__secondary`, `__meta` | `<ul class="bb-list"><li><a class="bb-list__item" href="#"><span class="bb-list__body"><span class="bb-list__primary">Title</span><span class="bb-list__secondary">Detail</span></span><span class="bb-list__meta">Oct</span></a></li></ul>` (selected row: `aria-selected="true"` or `aria-current` draws the hold frame) |
| `.bb-grid`, `__item`, `__art`, `__label`, `__title`, `__meta` | `<ul class="bb-grid"><li><a class="bb-grid__item" href="#"><img class="bb-grid__art" alt="…"><span class="bb-grid__label"><span class="bb-grid__title">Title</span><span class="bb-grid__meta">2024</span></span></a></li></ul>` |
| `.bb-pricelist`, `__name`, `__price`, `__desc` | `<ul class="bb-pricelist"><li><h3 class="bb-pricelist__name">Cover</h3><span class="bb-pricelist__price">€1,600</span><p class="bb-pricelist__desc">Front, spine, back</p></li></ul>` |
| `.bb-field-group`, `.bb-label`, `.bb-field`, `.bb-help`, `.bb-error`, `.bb-required` | `<div class="bb-field-group"><label class="bb-label" for="e">Email<span class="bb-required" aria-hidden="true">*</span></label><input class="bb-field" id="e" type="email" required aria-describedby="e-err" placeholder="you@example.com"><p class="bb-error" id="e-err" hidden>Add an @, like name@example.com.</p></div>` |
| `.bb-hero`, `__lede`, `__aside` | `<section class="bb-hero"><div><p class="bb-display">Bread since 6 am</p><p class="bb-hero__lede">…</p></div><div class="bb-hero__aside"><h2 class="bb-header">Opening hours</h2><dl class="bb-kv">…</dl></div></section>` |
| `.bb-address` | `<h2 class="bb-header bb-header--plain">Visit us</h2><address class="bb-address">Oudegracht 1, Utrecht<br><a href="tel:+31301234567">+31 30 123 4567</a><br><a href="mailto:hi@example.com">hi@example.com</a></address>` |
| `.bb-dropdown` | `<select class="bb-dropdown" id="t"><option>Cover</option></select>` |
| `.bb-slider` | `<input class="bb-slider" type="range" style="--bb-value:22%">` (update `--bb-value` on input) |
| `.bb-toggle`, `__track` | `<label class="bb-toggle"><span>Rush job</span><input type="checkbox" role="switch"><span class="bb-toggle__track" aria-hidden="true"></span></label>` |
| `.bb-option`, `.bb-check`, `.bb-radio`, `.bb-fieldset` | `<label class="bb-option"><input class="bb-check" type="checkbox"> Send me a copy</label>` |
| `.bb-buttons`, `--start`, `.bb-btn`, `--primary`, `--plain`, `--block` | `<div class="bb-buttons"><button class="bb-btn bb-btn--plain" type="button">Clear</button><button class="bb-btn bb-btn--primary">Send</button></div>` |
| `.bb-dialog`, `__title`, `__body`, `__buttons` | `<dialog class="bb-dialog" aria-labelledby="d"><h2 class="bb-dialog__title" id="d">Clear form</h2><div class="bb-dialog__body"><p>Clear everything?</p></div><form method="dialog" class="bb-dialog__buttons"><button class="bb-btn" value="cancel">Cancel</button><button class="bb-btn" value="ok">Clear</button></form></dialog>` |
| `.bb-toast`, `--center`, `__action` | `<div class="bb-toast" role="status" hidden>Email address copied.</div>` |

Also in `components.css` (not used in the demo): `.bb-divider`, `.bb-contextmenu`, `.bb-activity`, `.bb-progress--paused`, `.bb-indicator`, `.bb-empty`, `.bb-peek-target` / `.bb-peeking`.

### Content patterns

- **Key–value rows** (facts, opening hours, specs): `.bb-kv` — 44px rows, key left in secondary text, value right in medium weight, 1px dividers.
- **Price list** (item, description, price): `.bb-pricelist` — name and price both at list-primary size (18px; price medium, tabular figures), description below at 14px. Never put prices in `__meta` or caption sizes.
- **Task screens:** open on a compact list or grid. Give a selected item its own screen with a hierarchical Back action at the far left and the slanted accent divider. Keep common actions on the bottom bar, and place the signature action above its centre. A compose screen uses Cancel and Send in the title bar, with top actions taking over from the bottom bar for that task. See the 10.3 examples on pp. 23–36.
- **Address / contact block:** the address goes in a **plain footer section with a header**: `<h2 class="bb-header bb-header--plain">Visit us</h2>` followed by `<address class="bb-address">`. One line per item (street, town, phone, email); phone and email are real `tel:`/`mailto:` links whose visible text is the full number/address, so it can be read and selected. Don't hide them behind icons or an action-menu item only.
- **Required fields and errors:** put `<span class="bb-required" aria-hidden="true">*</span>` inside the label, `required` on the control (that already exposes "required" to screen readers; add `aria-required="true"` only on custom widgets), and a one-line legend above the form ("* required"). Inline error: `.bb-error` below the field (red "!" disc + fix-it sentence in error text), linked with `aria-describedby`; set `aria-invalid="true"` on the field, which draws a 2px red inner frame. Show it when the user leaves the field, hide it once fixed.
- **Option groups:** check boxes and radios go in a `.bb-fieldset` (16px below it). A loose `.bb-option` or `.bb-toggle` row followed by any other field automatically gets a 16px gap, so the next label never touches the last option.
- **Footer:** no footer bar (the action bar owns the bottom edge). End the page with the address section above, then a line or two of secondary 14px text, with enough bottom padding to clear the action bar.

## Voice & copy

- BlackBerry's voice: optimistic, conversational, approachable, but respected by technical users. Be helpful (say what to do), concise, positive (never blame the user), everyday words.
- **Errors:** describe the fix, not the failure ("Check the address, it needs an @." rather than "Invalid input"). Show them inline next to the field as soon as the user leaves it.
- **Buttons and actions:** single-word verbs where possible ("Send", "Delete", "Save", "Cancel"). Toggle labels describe the state ("On"), not the action ("Turn on"). Use positive option labels ("Show", not "Hide"). Drop-down lists never offer just "Yes"/"No"; use a check box.
- **Dialogs:** a short title that names the app or function; body of at most two sentences; a confirmation is phrased as a question; 1–4 buttons side by side.
- **Toasts:** one line, readable in under 3 seconds. A toast with a button is only for **Undo** after a delete.
- **Capitalisation:** UI labels (buttons, actions, menu items, tabs, headers, dialog titles) use **sentence case** in this skill. The 2015 guide's own screenshots mix Title Case ("Add Alarm", "View Album"); follow sentence case on the web for consistency. Page headings: sentence case. Body text: sentences. The only all-caps text is the tiny progress label, set by CSS.
- **Ellipsis:** the guide has no ellipsis rule and its menus and action bars show none ("Set As", "Properties"). Don't add "…" to buttons, actions or menu items, even when they open a dialog or sheet. Use "…" only for truncated text.

## Interaction principles

- **Content first, chrome second.** Add a title bar only when the context isn't obvious; let image views hide their bars and bring them back on tap.
- **Actions live at the bottom, within thumb reach.** Frequent ones in the action bar, the single most frequent as the signature action, the rest in the action menu.
- **Back is hierarchical,** not historical: it goes up one level. On the web it is a link to the parent page, never `history.back()`. It sits far left.
- **Peek:** dragging from Back (or swiping right on the content) slides the current screen aside to reveal the level beneath without leaving. Web translation: on hover/press of Back, add `.bb-peeking` to the body so `.bb-peek-target` nudges 24px right; optionally show a parent preview. Swipe-between-items becomes horizontal `scroll-snap` carousels. Keep every gesture backed by a visible button.
- **Highlight only what can act.** Touch = immediate highlight; scrolling never highlights; touch-and-hold shows a 4px primary frame filling with colour before a context menu; disabled items are dimmed or removed.
- **Save implicitly;** confirm only data that's expensive to recreate. Prefer Undo over "Are you sure?" for ordinary deletes.
- **Prevent errors:** smart defaults, flexible input formats, fields sized to their content, required-field validation as you go.
- **Motion is sequential and purposeful:** menus and sheets slide in from the right, the tab menu from the left, the app menu from the top. At most two transitions per element.

## Adapting to a modern website

- **Responsive:** 375px → single column, 16px gutters, tab menu behind the action-bar button. ≥1024px → tab menu docked left, content max 880–1040px. The action bar stays at the bottom at all widths, with the same item count at every width (≤ 4 besides the signature, see the action-bar rule).
- **Themes:** dark default; `data-theme="bright"` on `<html>`. To follow the OS instead, map `prefers-color-scheme: light` to the bright values for `:root:not([data-theme])`.
- **Contrast fixes (deliberate deviations):** coloured text uses `--bb-accent-text` (Sky in dark `#1FA5DC`, in bright `#087099`), because `#0092CC` is 4.2:1 on `#282828` and 3.5:1 on white. Text on a primary fill uses the base shade (`#087099` + white = 5.5:1). Bright tertiary text `#828282` → `#767676`. Buttons, fields and toggles get a thin 3:1 edge that the original didn't need. Yellow in bright is replaced by a darker olive.
- **Focus:** BB10's trackpad highlight becomes a 2px primary-colour outline on every focusable element (inset on full-width rows). Never remove it.
- **Hover:** BB10 had none (touch and trackpad). A faint 6% wash on actions/rows and a slight lighten on buttons, only under `(hover: hover)`, is a **web addition**. Never use a full primary fill for hover; that means "selected".
- **Motion:** 200–280ms slides; `prefers-reduced-motion` removes all transitions and the spinner animation.
- **Semantics:** real `<button>`/`<a>`, `<dialog>` for the action menu and dialogs, `<nav>` for sidebar and action bar, `<input type=checkbox role=switch>` for toggles, `<progress>`, visible `<label>`s. The guide allows hint text instead of labels; on the web **always keep a visible label** and use hint text as an example only.
- **How much:** whole site for a personal site, app landing page or product microsite. Light touch: palette + Source Sans 3 (light hero, medium headers) + primary rules under headers + flat filled fields + a bottom action bar with a signature circle.

## Common mistakes

| Mistake | Fix |
|---|---|
| A landing-page hero pushes the app controls below the fold | Start with the first task or content view. Keep the signature action visible and show the selected item on a dedicated screen. |
| Navigation tabs across the top like Android/iOS | Tabs and actions belong in the **bottom** action bar or the left tab menu |
| Floating action button in a corner (Material) | The signature circle sits in the **centre** of the action bar, half above it, with a label |
| Rounded cards, pills and soft shadows everywhere | Sharp squares and perfect circles only; shadows only under the circle, menus, dialogs |
| Blue-on-white body links/text at `#0092CC` | Use `--bb-accent-text` (base shade in bright) |
| Bordered input boxes | Flat filled fields; primary frame only on focus |
| Bold (700) headings | BB10 uses nothing heavier than medium: medium (500) for headers, light for big type |
| Action menu as a dropdown under the ⋮ | Full-height panel from the **right**, rows bottom-anchored, Delete last |
| Back on the right, or Back to close the site | Back far left with the slanted primary stroke; it goes up a level |
| Delete in the action bar | Put it last in the action menu (and offer Undo) |
| Several accent colours for decoration | One primary colour; the red/yellow/green/blue content colours only for status icons |
| Grey bars over a grey page | Pure black or pure white canvas; bars are `#282828` / `#F5F5F5` |
| BlackBerry logo, keyboard photos or phone frames as decoration | Use your own mark; the style lives in the UI, not the device |
| Emoji as icons | Flat single-colour glyphs (light grey on dark, dark grey on bright) |
| Placeholder-only fields | Visible label above, light-italic hint inside |
| Letter avatars in coloured circles on every list row | Plain list rows; icons only when they carry meaning, as flat glyphs |

## Legal

Paraphrase the guide, don't paste it; its text and figures are © BlackBerry. Don't use the BlackBerry name or logo as branding, device imagery, the BB10 system icon set or Slate Pro (Monotype). Source Sans 3 is licensed under the SIL Open Font License. Describe results as "inspired by BlackBerry 10" and never imply affiliation with or endorsement by BlackBerry Limited. BlackBerry is a trademark of BlackBerry Limited.
