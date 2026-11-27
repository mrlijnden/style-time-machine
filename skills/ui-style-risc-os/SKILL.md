---
name: ui-style-risc-os
description: Use when styling, theming or branding a website/app to look like RISC OS 3 (Acorn Computers, 1993) — e.g. "RISC OS style", "Acorn Archimedes UI", "Wimp desktop look", "cream active title bar", "icon bar at bottom", "3D slab buttons with yellow default trough", "British 1990s workstation GUI".
---

# RISC OS 3 (Acorn, 1993)

## Overview

RISC OS 3 is Acorn Computers' famously fast, clean desktop GUI for the ARM-based Archimedes and RiscPC workstations. Its unmistakable visual signature combines the **16-colour Wimp greyscale desktop with a warm cream active title bar (`#eeeeaa`)**, **3D NewLook chiselled slab controls with a recessed cream trough around the default action button**, **zero per-window menu bars** (replaced by floating Menu-button menus with grey title banners and white bodies), and the **Icon Bar** pinned along the foot of the screen.
Source: [RISC OS 3 Style Guide (Issue 1, July 1993) on aresluna.org](https://aresluna.org/ui-style-guides/RISC%20OS/RISC%20OS%20Style%20Guide%20(1993,%20v1).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/risc-os/`). `tokens.css` imports Arimo, Tinos, and IBM Plex Mono from Google Fonts (no proprietary fonts).
2. Load `tokens.css` first, then `components.css`.
3. Put `class="riscos"` on `<body>` and wrap the desktop layout in `<div class="riscos-desktop">` with `<main class="riscos-workspace">` above the bottom `<nav class="riscos-iconbar">`. `tokens.css` sets `color-scheme: light`. Add `data-theme="greyscale"` on `<html>` for the Acorn A4 greyscale mode referenced in Chapter 12.
4. **Read `example.html` before building.** It demonstrates active/inactive Wimp windows, the recessed cream default action button, floating menus, adjuster arrows, pop-up selectors, 3-part sliders, etched group boxes, the bottom Icon Bar, and all six content patterns.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--riscos-desktop` | `#777777` (Wimp 4) | Mid-dark grey desktop pinboard |
| `--riscos-surface` | `#dddddd` (Wimp 1) | Window body, dialogue boxes, action buttons, icon bar |
| `--riscos-title-active` | `#eeeeaa` (Wimp 12) | Active window title bar & default action trough |
| `--riscos-title-inactive` | `#bbbbbb` (Wimp 2) | Inactive window title bar & menu header |
| `--riscos-surface-alt` | `#ffffff` (Wimp 0) | Writable fields, menu body, lists, 3D highlight |
| `--riscos-ink` / `--riscos-border` | `#000000` (Wimp 7) | Primary ink and crisp `1px` window/menu borders |
| `--riscos-caret` | `#dd0000` (Wimp 11) | Iconic red RISC OS text caret (`#aa0000` for accessible error copy) |
| `--riscos-link` | `#004499` (Wimp 8) | Dark blue pop-up arrow accent & accessible web links |
| `--riscos-font-ui` | `'Arimo', 'Helvetica Neue', Arial, sans-serif` | Free substitute for Acorn Homerton (Helvetica) |
| `--riscos-font-mono` | `'IBM Plex Mono', monospace` | Free substitute for Acorn Corpus / coordinates / paths |
| `--riscos-radius` | `0px` | Strictly square Wimp slabs (except circular radio buttons) |
| `--riscos-group-gap` | `16px` | Enforced space after checkbox/radio option groups |

## Typography

- **Original:** RISC OS 3.1 (1993) shipped with the bitmap fixed-pitch Wimp System Font while explicitly preparing developers for proportional anti-aliased **Homerton** (Acorn's Helvetica metric clone), **Trinity** (Times), and **Corpus** (Courier) via the Outline Font Manager (pp. 44, 47, 59).
- **Web substitutes:** **Arimo** (Apache 2.0, metrically matched to Helvetica/Homerton) for all UI chrome, menus, labels, and body copy; **Tinos** (Apache 2.0, for Trinity) for document/cartographic specimens; **IBM Plex Mono** (SIL OFL, for Corpus) for file paths, keyboard shortcuts, and tabular prices. Never embed proprietary system fonts.
- **Roles:** Title bars & menu headers `14px` semibold centered; buttons, menu items, body copy, and prices `14px` regular; writable inputs `16px` (prevents mobile zoom); captions/icon bar labels `12px`; hero `<h1>` `24px` bold.

## Colour

The Wimp defines 16 standard desktop colours (Ch. 12 pp. 79–80, Ch. 16 pp. 95–101):

| Role | Wimp # | Hex | Usage |
|---|---|---|---|
| White / Highlight | Wimp 0 | `#ffffff` | Writable fields, menu body, top/left 3D slab highlight |
| Very light grey | Wimp 1 | `#dddddd` | Dialogue & window surfaces, raised button faces, icon bar |
| Light grey | Wimp 2 | `#bbbbbb` | Inactive title bar, menu title banner, scroll slider |
| Mid-light grey | Wimp 3 | `#999999` | Scroll bar track well |
| Mid-dark grey | Wimp 4 | `#777777` | Desktop pinboard, bottom/right 3D slab shadow |
| Dark grey | Wimp 5 | `#555555` | Slider value fill, muted body metadata (`5.4:1` on `#dddddd`) |
| Black | Wimp 7 | `#000000` | Primary text, crisp `1px` window/menu/writable borders |
| Dark blue | Wimp 8 | `#004499` | Pop-up menu arrow sprite, web links (`6.7:1` on `#dddddd`) |
| Red | Wimp 11 | `#dd0000` | Text caret (`caret-color`); darkened to `#aa0000` (`5.4:1`) for inline error text |
| Cream | Wimp 12 | `#eeeeaa` | Active window title bar & default action button recessed trough |

**Building 3D NewLook bevels:** Depth uses sharp `2px` unblurred inset borders — never CSS drop shadows or gradients. **Slab out** (`R5`: action buttons, title gadgets, unchecked option buttons) uses `#ffffff` top/left and `#777777` bottom/right. **Slab in** (`R2`: display fields, depressed controls, slider wells) reverses them. **Default action buttons** (`R6,3`) wrap a raised slab inside a `#eeeeaa` recessed trough (`padding: 3px`). **Group boxes** (`R4`) etch a `1px` `#777777` border paired with a `1px` `#ffffff` inner/outer highlight.

## Layout & spacing

RISC OS measures layout in OS units (1 CSS px ≈ 2 OS units at Mode 12/standard web scaling; Ch. 16 pp. 93–101):
- **Minimum control gap:** `8 OS units` → `4px` (`--riscos-gap-1`); standard gap `8px` (`--riscos-gap-2`).
- **Group box clearance:** `8px` horizontal / `4px–12px` vertical inside; legend overlaps top rule `16px` from the left edge (p. 101).
- **Dialogue proportions:** Keep dialogues compact (max `800×600` OS units; A4 `1:1.414` aspect ratio recommended, p. 97). Never fill a screen with wall-to-wall dense controls.
- **Window cascade:** First window centred; subsequent windows offset `48 OS units` (`24px`) downward (p. 95).
- **Action button placement:** Default action button always sits **bottom-right**; sibling action buttons align along the bottom edge with equal widths (p. 52).
- **Option groups:** Enforce `--riscos-group-gap: 16px` below every checkbox or radio group before the next field.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Window | `1px #000` frame, no drop shadow, Back/Close/Title/Toggle-size bar, optional right scroll bar | Active = `#eeeeaa` title bar; inactive = `#bbbbbb` | `.riscos-window`, `--active`, `--white`, `__bar`, `__gadget`, `__title`, `__frame`, `__body` |
| Toolpane | Attached strip beneath title bar for frequent actions (replaces menu bar) | Pressed slab-in on toggle buttons | `.riscos-toolpane`, `__group` |
| Action button | Raised 3D grey slab (`#dddddd`), square corners | Hover slight brighten (web addition), active slab-in, disabled `#666` | `.riscos-btn`, `--compact`, `.riscos-buttons`, `--start` |
| Default button | Raised slab nested inside a `#eeeeaa` recessed cream trough | Same as action button, semibold label | `.riscos-btn-default > .riscos-btn` (or `.riscos-btn--default`) |
| Writable field | `#ffffff` background, `1px #000` border, red caret (`#dd0000`) | Focus `2px #004499` outline, `aria-invalid="true"` red frame | `.riscos-field` (`text`, `email`, `tel`, `number`, `date`, `time`, `datetime-local`, `textarea`, `select`) |
| Display field | Read-only value recessed in `R2` grey well | Static | `.riscos-display` |
| Option button (checkbox) | `20px` square 3D grey slab, label to right | Checked = depressed slab-in with black `✓` | `.riscos-option`, `.riscos-option-group` |
| Radio button | `20px` circular 3D grey button, label to right | Selected = depressed circle with black dot | `.riscos-radio`, `.riscos-option-group--inline` |
| Pop-up menu selector | Recessed display field + square raised button with blue arrow & tiny menu icon | Expanded menu opens immediately to right (p. 96) | `.riscos-popup`, `__value`, `__btn` |
| Adjuster arrows | Paired `▽` (left) and `△` (right) slabs with `0px` gap beside numeric field | Active slab-in | `.riscos-adjust`, `__field`, `__pair`, `__btn`, `__unit` |
| Slider | 3-part control: recessed well, white track, Wimp 5 (`#555`) value bar | Interactive range sync | `.riscos-slider`, `__well`, `__track`, `__bar`, `__input` |
| Group box | Etched `R4` double groove with top-left overlaid `<legend>` | — | `.riscos-group`, `__legend` |
| Floating Menu | **No menu bar!** `1px #000` box, no shadow, `#bbbbbb` beveled title, `#ffffff` body, dotted rules | Hover/focus black invert, `--ticked` (`✓`), disabled `#888` | `.riscos-menu`, `__title`, `__list`, `__item`, `--ticked`, `__shortcut`, `__arrow`, `__sep` |
| Scrollbar / Scrollpane | Right-edge Wimp bar (arrows + `#999` well + `#bbb` slider + resize corner) & styled native scrollpane | Active arrows invert bevel | `.riscos-scrollbar`, `__arrow`, `__well`, `__slider`, `__resize`, `.riscos-scrollpane` |
| Dialog & Alert | Standard Wimp chrome `<dialog>`, centred message, bottom-right cream default button | Native modal backdrop | `.riscos-dialog`, `.riscos-alert`, `__body`, `__msg` |
| View Tabs | Row of 3D slabs acting as radio view switcher (per Ch. 9 p. 61) | `aria-selected="true"` = cream `#eeeeaa` depressed slab | `.riscos-tabs`, `__tab` |
| List & Table | White pane with dotted rows (selected row inverted black) or beveled header table | `--selected` black fill / white text | `.riscos-list`, `__item`, `--selected`, `.riscos-table` |
| Icon Bar & Sprites | Sticky bottom bar (`#dddddd`, `1px #000` top rule); drives left, `!Apps` right; square `2px` border for file icons | Hover/expanded cream highlight | `.riscos-iconbar`, `__left`, `__right`, `__slot`, `.riscos-sprite`, `.riscos-file-icon`, `.riscos-pinboard`, `.riscos-pin-icon` |

### Heading & Title-Bar Semantics Rule

Keep one unambiguous rule: **when a page presents a hero inside the main window, `.riscos-window__title` is decorative (`<div>`) showing the directory/file path (e.g. `ADFS::Maps.$.CamValley`), and the page's single `<h1>` lives inside `.riscos-hero__main`.** Secondary windows use `<h2>` inside `.riscos-window__body` (or as the title if the window has no body heading). `example.html` follows this rule strictly.

### Markup cheatsheet (public API)

All unprefixed classes in `example.html` are page-specific layout helpers only (noted in its `<style>` comment). Every `.riscos-*` class used in `example.html`:

| Class | Minimal markup |
|---|---|
| `.riscos`, `.riscos-desktop`, `.riscos-workspace` | `<body class="riscos"><div class="riscos-desktop"><main class="riscos-workspace">…</main></div></body>` |
| `.riscos-pinboard`, `.riscos-pin-icon` | `<div class="riscos-pinboard"><button class="riscos-pin-icon"><svg class="riscos-sprite">…</svg><span class="riscos-pin-icon__label">!App</span></button></div>` |
| `.riscos-window` (`--active`, `--white`) | `<section class="riscos-window riscos-window--active"><header class="riscos-window__bar"><button class="riscos-window__gadget">…</button><div class="riscos-window__title">Path</div><button class="riscos-window__gadget riscos-window__gadget--right">…</button></header><div class="riscos-window__frame"><div class="riscos-window__body">…</div></div></section>` |
| `.riscos-scrollbar` | `<div class="riscos-scrollbar" aria-hidden="true"><button class="riscos-scrollbar__arrow">▲</button><div class="riscos-scrollbar__well"><span class="riscos-scrollbar__slider"></span></div><button class="riscos-scrollbar__arrow">▼</button><button class="riscos-scrollbar__resize">◰</button></div>` |
| `.riscos-toolpane` | `<div class="riscos-toolpane"><div class="riscos-toolpane__group"><button class="riscos-btn riscos-btn--compact">Menu ▾</button></div></div>` |
| `.riscos-btn`, `.riscos-btn-default`, `.riscos-buttons` | `<div class="riscos-buttons"><button class="riscos-btn">Cancel</button><span class="riscos-btn-default"><button class="riscos-btn">Save</button></span></div>` (right-aligned by default; add `.riscos-buttons--start` for left alignment) |
| `.riscos-tabs` | `<div class="riscos-tabs" role="tablist"><button class="riscos-tabs__tab" role="tab" aria-selected="true">All</button></div>` |
| `.riscos-group` | `<fieldset class="riscos-group"><legend class="riscos-group__legend">Options</legend>…</fieldset>` |
| `.riscos-field-row`, `.riscos-label`, `.riscos-field` | `<div class="riscos-field-row"><label class="riscos-label" for="n">Name <span class="riscos-required">*</span></label><div><input class="riscos-field" id="n" required aria-describedby="e"><span class="riscos-error" id="e"></span></div></div>` (add `.riscos-label--start` for stacked labels; precede form with `<p class="riscos-legend">* Required field</p>`) |
| `.riscos-display`, `.riscos-popup` | `<div class="riscos-popup"><div class="riscos-display riscos-popup__value">Choice</div><button class="riscos-popup__btn">…</button></div>` |
| `.riscos-adjust` | `<div class="riscos-adjust"><input class="riscos-field riscos-adjust__field" type="number"><span class="riscos-adjust__pair"><button class="riscos-adjust__btn">▽</button><button class="riscos-adjust__btn">△</button></span><span class="riscos-adjust__unit">mm</span></div>` |
| `.riscos-slider` | `<div class="riscos-slider"><div class="riscos-slider__well"><div class="riscos-slider__track"><div class="riscos-slider__bar" style="width:60%"></div></div></div><input class="riscos-slider__input" type="range"></div>` |
| `.riscos-option-group`, `.riscos-option`, `.riscos-radio` | `<fieldset class="riscos-option-group"><legend class="riscos-option-group__legend">Layers</legend><label class="riscos-option"><input type="checkbox"><span>Contours</span></label></fieldset>` (add `--inline` for horizontal radios) |
| `.riscos-menu` | `<div class="riscos-menu" role="menu"><div class="riscos-menu__title">App</div><ul class="riscos-menu__list"><li><button class="riscos-menu__item riscos-menu__item--ticked"><span>Grid</span><span class="riscos-menu__shortcut">F3</span><span class="riscos-menu__arrow">▸</span></button></li><li><hr class="riscos-menu__sep"></li></ul></div>` |
| `.riscos-btn.is-pressed` | `<button class="riscos-btn is-pressed">Grid</button>` (slabbed-in state drawn statically, for docs) |
| `.riscos-menu--inline` | `<div class="riscos-menu riscos-menu--inline" role="menu">…</div>` (menu or submenu drawn open in the flow instead of floating) |
| disabled option | `<label class="riscos-option"><input type="checkbox" disabled><span>Contours</span></label>` (shaded label; same for `.riscos-radio`) |
| `.riscos-dialog`, `.riscos-alert` | `<dialog class="riscos-dialog"><header class="riscos-window__bar"><div class="riscos-window__title">Save as</div></header><form method="dialog" class="riscos-dialog__body">…</form></dialog>` (use `.riscos-alert`, `.riscos-alert__body`, `.riscos-alert__msg` for warnings) |
| `.riscos-scrollpane`, `.riscos-list`, `.riscos-file-icon` | `<div class="riscos-scrollpane"><ul class="riscos-list"><li class="riscos-list__item riscos-list__item--selected"><span>Item</span><span>12K</span></li></ul></div>` / `<div class="riscos-file-icon">…</div>` |
| `.riscos-heading`, `.riscos-status`, `.riscos-footer` | `<h2 class="riscos-heading">Heading</h2>` / `<div class="riscos-status" aria-live="polite"></div>` / `<footer class="riscos-footer"><span>Left</span><span>Right</span></footer>` |
| `.riscos-iconbar` | `<nav class="riscos-iconbar"><div class="riscos-iconbar__left"><button class="riscos-iconbar__slot">…</button></div><div class="riscos-iconbar__right">…</div></nav>` |

### Content patterns

- **(a) Key–value rows (`.riscos-kv`):** Modeled directly on the RISC OS Info dialogue box (p. 44) — right-aligned labels without colons (`.riscos-kv__key`) paired with recessed `R2` grey display fields (`.riscos-kv__val`).
  `<dl class="riscos-kv"><dt class="riscos-kv__key">Hours</dt><dd class="riscos-kv__val">09:00 – 17:30</dd></dl>`
- **(b) Price list (`.riscos-pricelist`):** Crisp bordered white list with bold item name, muted description, and **body-size (`14px`)** monospace tabular price in a recessed display well — never caption-sized.
  `<ul class="riscos-pricelist"><li class="riscos-pricelist__item"><span class="riscos-pricelist__name">Sheet 14</span><span class="riscos-pricelist__desc">1:25,000 rag</span><span class="riscos-pricelist__price">£38.00</span></li></ul>`
- **(c) Hero / site header (`.riscos-hero`):** Two-column grid inside the primary window: `.riscos-hero__main` holds `<h1>`, lead copy, and action buttons; `.riscos-hero__facts` holds an etched box of key facts (e.g. hours). On mobile (`<= 720px`), `.riscos-hero__facts` stacks directly below `.riscos-hero__main` and **before** all subsequent sections.
  `<div class="riscos-hero"><div class="riscos-hero__main"><h1>Title</h1><p class="riscos-hero__lead">…</p></div><aside class="riscos-hero__facts"><h2 class="riscos-hero__facts-title">Hours</h2>…</aside></div>`
- **(d) Address / contact block (`.riscos-address`):** Semantic `<address>` placed inside an Info window or bottom section, with full selectable phone and email text inside `tel:` and `mailto:` links.
  `<address class="riscos-address"><p class="riscos-address__line">142 Chesterton Road</p><div class="riscos-address__contact"><a href="tel:+441223550193">+44 1223 550193</a><a href="mailto:press@camvalley.example">press@camvalley.example</a></div></address>`
- **(e) Required fields & validation errors:** Show `<span class="riscos-required">*</span>` beside required labels, a `.riscos-legend` line at top of the form, native `required` (`aria-required` only on custom non-input widgets), and inline `.riscos-error` linked via `aria-describedby` with `aria-invalid="true"` on the invalid field.
- **(f) Option groups (`.riscos-option-group`):** Enforces `margin-bottom: var(--riscos-group-gap)` (`16px`, never `0`) between checkbox/radio groups and any following control.
- **Footers (`.riscos-footer`):** Subtle etched horizontal groove inside the window bottom with muted `12px` metadata; the desktop's persistent bottom chrome is the `.riscos-iconbar`.

## Voice & copy

- **Capitalisation scope:**
  - *Menu items, option/radio labels, and field labels:* **Sentence case** — initial capital only (`Set type`, `Print borders`, `Paper stock`; p. 44).
  - *Page headings and proper names:* Title Case (`Cam Valley Cartography`, `Engraved Sheet Editions`).
  - *Window chrome names in documentation:* Initial capital (`Title bar`, `Close icon`, `Back icon`), except `slider` and `scroll bar` which stay lowercase (p. 27).
  - *Sentences & error messages:* Normal British English sentence case.
- **No colons on labels:** Never append `:` to dialogue field labels (`Name`, `Copies`, `Paper stock` — explicitly mandated on p. 100).
- **Action buttons:** Use single imperative verbs (`Save`, `Print`, `Send order`, `Discard`); never use `Yes`, `No`, or `Go` (pp. 52, 63, 98). Use `OK` only when a single verb cannot describe mixed settings.
- **Ellipsis rule scope:** Append `…` ONLY to menu items or action buttons that open a persistent dialogue box (`Save as…`, `Commission…`). Never combine `…` with a submenu arrow `▸` (p. 36), and never put `…` on ordinary in-page navigation links.
- **Plain-English errors:** State what went wrong and what to do (`Please fill in the Name field`); avoid jargon like `fatal`, `abort`, `corrupt`, or hex addresses (pp. 63–64). Prefer plain terms like `Upright` and `Sideways` over `Portrait` and `Landscape` (p. 56).

## Interaction principles

- **Three-button mental model (Select / Menu / Adjust):** On desktop, clicking `Select` activates and dismisses menus/dialogues; `Menu` opens the single window or icon-bar menu tree; `Adjust` applies actions or toggles choices while keeping the menu or dialogue open (pp. 13–14, 36, 52). On web/touch, expose a clear `Menu ▾` toolpane trigger alongside right-click.
- **Single discoverable menu tree:** Avoid hiding scattered micro-menus; provide one predictable menu per window plus an icon-bar menu with `Info` at top and `Quit` at bottom (pp. 35, 44).
- **Delayed action in dialogues:** Users adjust settings freely, then commit with the bottom-right default action button or revert cleanly via `Cancel` / `Escape` (pp. 48, 51).
- **Non-modal toolboxes & multi-tasking:** Keep frequent tools accessible in an attached toolpane or floating toolbox without locking out other windows (pp. 6, 64).
- **Grey out, never hide:** Keep unavailable menu items visible in shaded grey rather than removing them so users learn the full capability map; never grey out a parent item that opens a submenu (p. 36).
- **Test in monochrome/greyscale:** Never rely on colour alone to convey state — use 3D slab depth, checkmarks, ticks, and text (p. 80).
- **Instant redraw responsiveness:** Prefer crisp, immediate state transitions (`0ms`) over decorative animations (p. 92).

## Adapting to a modern website

- **Responsive & mobile navigation:** Below `720px`, hide the decorative desktop scroll bar chrome, stack two-column window grids and hero side facts vertically (facts immediately after hero, before lower sections), expand buttons to `>= 38px` tall, keep inputs at `16px` to prevent iOS auto-zoom, and let `.riscos-iconbar` scroll horizontally as a tactile bottom dock alongside the `Menu ▾` button.
- **Accessibility:** Pair high-contrast inks (`#000000` on `#dddddd` = `15.5:1`, `#004499` on `#dddddd` = `6.7:1`, `#aa0000` on `#dddddd` = `5.4:1`) with clear `2px` `:focus-visible` outlines, real `<button>`, `<dialog>`, `<address>`, `<fieldset>`/`<legend>`, and `prefers-reduced-motion` support. Note that subtle button hover brighten (`#e4e4e4`) and visible focus rings are deliberate web additions absent from 1993 RISC OS.
- **Scope of application:** Works well as a full desktop-metaphor portfolio/catalogue site (with 1–3 windows above an Icon Bar) or scoped to a single focal Wimp window embedded in an editorial page.

## Common mistakes

| Mistake | Fix |
|---|---|
| Adding a horizontal menu bar across the top of a window | RISC OS famously has **no menu bars**; use a floating `.riscos-menu` (triggered via `Menu ▾` / right-click) and optional `.riscos-toolpane` |
| Making the default action button just a thick black border (like Mac/Win95) | Nest the raised 3D grey slab inside a **recessed `#eeeeaa` cream trough** (`.riscos-btn-default`) |
| Putting colons on form labels (`Name:`, `Copies:`) | Omit colons on all dialogue labels per Ch. 16 p. 100 |
| Adding blurred `box-shadow` drop shadows to windows or menus | Keep crisp `1px solid #000000` edges and unblurred `2px` inset bevels |
| Putting `Yes` / `No` on confirmation alerts | Use explicit verbs (`Discard`, `Cancel`, `Save`) with the default action at bottom-right |
| Setting prices at tiny `11px` caption size | Keep `.riscos-pricelist__price` at full body size (`14px`) with tabular numerals |
| Using `100vh` on `html`/`body` or hiding content behind a fixed Icon Bar | Let `.riscos-desktop` grow naturally with `.riscos-iconbar` at its foot (add `.riscos-iconbar--sticky` only inside bounded app shells) |

## Legal

Paraphrase Acorn's guidelines in your own words; do not reproduce passages verbatim or reuse Acorn trademarks, logos, or ROM sprites. Arimo and Tinos are Apache 2.0; IBM Plex Mono is SIL OFL. Describe designs built with this skill as "inspired by Acorn RISC OS 3 (1993)" and never imply affiliation with Acorn Computers or RISC OS Open Limited.
