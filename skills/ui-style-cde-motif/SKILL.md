---
name: ui-style-cde-motif
description: Use when styling, theming or branding a website/app to look like CDE / OSF Motif (Common Desktop Environment, Unix workstations, 1996) — e.g. "CDE style", "OSF/Motif UI", "Common Desktop Environment", "1996 Unix workstation look", "Motif diamond radio buttons", "CDE Front Panel", "Solaris/HP-UX/AIX desktop".
---

# CDE / OSF Motif (The Open Group, 1996)

## Overview

The Common Desktop Environment (CDE) unified Unix workstation interfaces (Solaris, HP-UX, AIX, Tru64) atop OSF/Motif with a deeply tactile, color-pervasive 3D look. Its unmistakable signatures are **thick chiseled 2px Motif bevels** in warm putty-stone (`#c2c0bc`) framed by a **dusty terracotta-mauve active window border (`#8c515d`)** over a **slate teal-blue backdrop (`#5e888c`)**, **diamond-shaped radio buttons**, **option menus marked with a tiny raised horizontal bar**, a **Menu Bar with `Help` strictly right-justified**, and the docked **CDE Front Panel** featuring a 2×2 workspace switcher (`One`–`Four`) and slide-up subpanel drawers (`▲`).
Source: [Common Desktop Environment Style Guide and Certification Checklist (1996) on aresluna.org](https://aresluna.org/ui-style-guides/OSF%20Motif%20and%20CDE/Common%20Desktop%20Environment%20Style%20Guide%20and%20Certification%20Checklist%20(1996).pdf) and [Motif and CDE 2.1 Style Guide (1997)](https://aresluna.org/ui-style-guides/OSF%20Motif%20and%20CDE/Motif%20and%20CDE%202.1%20Style%20Guide%20(1997)/toc.htm).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g., `styles/cde-motif/`), because every UI style skill uses those same filenames.
2. Load `tokens.css` first (it imports Google Fonts **Arimo** and **IBM Plex Mono**), then load `components.css`.
3. Put `class="cde"` on `<body>` and wrap page content in `<div class="cde-desktop">`. The default theme (`color-scheme: light`) is the 1996 CDE Default workstation palette; set `data-theme="teal"` on `<html>` (`color-scheme: dark`) for the CDE Icon Editor slate-teal interior (`cde-1.png`), or `data-theme="motif-gray"` for classic 1993 OSF/Motif 1.2 neutral gray.
4. **Read `example.html` before building** to inspect the exact markup for primary/secondary windows, right-aligned `Help` menu, diamond radios, bar option menus, recessed default-button moats, dialogs, and the Front Panel.

Files: `tokens.css` (`--cde-*`), `components.css` (`.cde-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--cde-desktop` | `#5e888c` | observed (`cde-1.png` slate teal-blue backdrop) |
| `--cde-active` | `#8c515d` | observed (`cde-1.png` dusty terracotta-mauve) |
| `--cde-inactive` | `#969696` | observed (`cde-1.png` inactive window frame) |
| `--cde-surface` | `#c2c0bc` | observed/harmonized (`cde-4.png`, `motif-2.png`) |
| `--cde-trough` | `#a2a09c` | observed (scrollbar trough, armed fill, moat) |
| `--cde-field` | `#f5f4f0` | observed (editable text fields, Figs. 7-1 & 7-2) |
| `--cde-bevel-light` / `-dark` | `#efede9` / `#5a5854` | observed (`2px` chiseled 3D shadow pair) |
| `--cde-select-bg` / `-ink` | `#45666b` / `#ffffff` | observed (`cde-1.png` Select dynamic color) |
| `--cde-ink` / `--cde-error` | `#000000` / `#7b1d2e` | adapted for WCAG AA+ contrast |
| `--cde-font-ui` / `-mono` | `Arimo` / `IBM Plex Mono` | web substitute (Helvetica / Lucida Typewriter) |
| `--cde-bevel` / `--cde-frame` | `2px` / `6px` | observed (`dtwm` resize border + Motif bevels) |
| `--cde-radius` | `0px` | stated/observed (strictly square-cornered) |
| `--cde-space-group` | `16px` | adapted from Motif grouping guidelines |

## Typography

- **Original system fonts:** X11 **Helvetica** (`-dt-interface user-`) and **Lucida Sans** for window titles, menu bars, buttons, and labels; **Courier** / **Lucida Sans Typewriter** (`-dt-interface system-`) for text fields, terminals, and numeric columns.
- **Freely licensed web substitutes:** **Arimo** (400/700, Apache 2.0 — metrically matched to Helvetica) for all UI chrome and body text, paired with **IBM Plex Mono** (400/600, SIL OFL) for text inputs, tables, telemetry values, and status bars. Never embed proprietary Helvetica or Lucida font files.
- **Type scale by role:**
  - Hero `<h1>` (body): `22px` bold (`--cde-text-xl`), line-height `1.25`
  - Panel/section headings (`<h2>`): `18px` bold (`--cde-text-lg`)
  - Window title bar: `15px` bold centered (`--cde-text-md`)
  - Menu bar, buttons, form labels, body copy, prices: `14px` (`--cde-text-base`), bold on chrome/labels
  - Compact toolbar captions, key–value specs, Front Panel workspace labels: `13px` (`--cde-text-sm`)
  - Status bar, menu accelerators, footnotes: `12px` (`--cde-text-xs`)

## Colour

CDE's color philosophy replaces black wireframe borders with pervasive **dynamic color sets**: every surface automatically computes a **TopShadow** (lighter tint), **BottomShadow** (darker shade), **Select** (darker armed/recessed fill), and contrasting **Foreground**.

| Role | Default (CDE 1996) | Teal (`data-theme="teal"`) | Motif Gray (`data-theme="motif-gray"`) |
|---|---|---|---|
| Desktop backdrop | `#5e888c` + `#51777b` stipple | `#425c61` | `#4d6a82` |
| Active window border | `#8c515d` (`#ffffff` title) | `#8c515d` (`#ffffff` title) | `#5e7d99` (`#ffffff` title) |
| Inactive window border | `#969696` (`#000000` title) | `#74787a` (`#ffffff` title) | `#969696` (`#000000` title) |
| Window / control face | `#c2c0bc` | `#5d8a8d` | `#b8b8b8` |
| Top / Bottom bevel | `#efede9` / `#5a5854` | `#90cbd1` / `#2a3e41` | `#e8e8e8` / `#545454` |
| Trough / armed fill | `#a2a09c` | `#45666b` | `#969696` |
| Editable field / list | `#f5f4f0` (`#000000` ink) | `#f5f4f0` (`#000000` ink) | `#ffffff` (`#000000` ink) |
| Selection highlight | `#45666b` / `#ffffff` | `#8c515d` / `#ffffff` | `#000000` / `#ffffff` |

- **How bevels are constructed:** Light comes from the upper-left (CDE Fig. 4-18). Raised surfaces (`border-width: 2px`) use `--cde-bevel-light` on top & left and `--cde-bevel-dark` on bottom & right. Recessed surfaces (text fields, scrollbar troughs, pressed buttons, selected diamonds/checkboxes, default-button moats) swap the pair (`dark` top/left, `light` bottom/right). Etched separators stack a `1px` dark top line over a `1px` light bottom line.

## Layout & spacing

- **Desktop canvas:** Center windows inside `.cde-desktop` (`max-width: 1080px`, `16px` horizontal padding) above the docked bottom-center **CDE Front Panel**.
- **Window framing:** Primary windows carry a `6px` outer resize border with visible L-seam tick marks `22px` from the top/bottom corners (Fig. 5-1), a `26px` title bar, Menu Bar, optional Tool Bar, `16px` body padding, and an optional lower-margin status bar (Fig. 8-2). Secondary windows omit Minimize, Maximize, and corner resize seams unless resizable (Fig. 5-2).
- **Form & dialog alignment:** Follow Motif's left-to-right, top-down flow (CDE Rule `dl`): right-align bold colon-terminated labels (`130px–168px` column) beside `12px`-gapped controls, group related choices inside etched `.cde-optgroup` frames with a mandatory `16px` (`--cde-space-group`) bottom gap, and place whole-dialog action buttons below a full-width etched `.cde-sep` at the bottom (Rule `dm`).
- **Spacing scale:** `4px` tight bevel gaps, `8px` inline control spacing, `12px` field rows and button gaps, `16px` window body padding and option-group separation, `18px–24px` vertical stack between windows.

## Components

### Title-bar & heading semantics rule
Use `<span class="cde-window__title">` (decorative window chrome) in the primary window's title bar and place the single page `<h1>` inside the primary window's `.cde-hero` so document outline and mobile readability stay unambiguous. Secondary windows and dialogs use `<h2 class="cde-window__title">` as their landmark heading.

| Component | Appearance | States | Classes |
|---|---|---|---|
| Window | `6px` chiseled frame + corner seams, `26px` title bar (`[—]` left, `[▪]` `[□]` right on primary) | active (`--active`), secondary (`--secondary`, no min/max) | `.cde-window`, `__inner`, `__titlebar`, `__wmenu`, `__title`, `__min`, `__max`, `__body`, `__status` |
| Menu Bar & Pull-down | Raised strip under title bar; underlined mnemonics; **`Help` right-justified**; dashed tear-off line | hover/expanded raised bevel, pressed sunken, disabled embossed | `.cde-menubar`, `__group`, `__group--help`, `__item`, `.cde-menu`, `__tearoff`, `__item`, `__sep`, `__accel` |
| Tool Bar | Sunken-trimmed bar under Menu Bar holding redundant quick commands (Rule `fe`) | toggle `aria-pressed` | `.cde-toolbar`, `__spacer`, `.cde-sep--v` |
| Push Button & Default Moat | `2px` raised square button (`0px` radius); default button sits inside a recessed `.cde-btn-moat` | hover slight lift, active/pressed sunken + trough fill, disabled embossed | `.cde-btn`, `--sm`, `--default`, `.cde-btn-moat`, `.cde-btn-row`, `--start`, `--spread` |
| Text / Date / Time Fields | `2px` sunken `#f5f4f0` monospace box (`text`, `email`, `number`, `date`, `time`, `datetime-local`, `textarea`) | focus `2px` black outline, invalid crimson bevel + `.cde-error`, disabled gray | `.cde-field-row`, `.cde-label`, `.cde-field`, `.cde-req`, `.cde-legend`, `.cde-error` |
| Diamond Radio | `13×13px` rotated 45° beveled diamond (`motif-2.png`) | unchecked raised surface, checked sunken `--cde-accent` fill | `.cde-radio`, `.cde-optgroup`, `__legend`, `__items`, `--stack` |
| Square Checkbox | `15×15px` beveled square (`motif-2.png`) | unchecked raised, checked sunken `--cde-accent` + check glyph | `.cde-check` |
| Option Menu | Raised beveled `<select>` with signature raised **horizontal bar** (`13×6px`) on the right (Fig. 7-1) | focus `2px` outline | `.cde-option-menu`, `__select`, `__bar` |
| Tabs (Notebook) | Raised folder tabs along top edge; active tab merges flush into panel | `aria-selected="true"` flush | `.cde-tabs`, `__list`, `__tab`, `__panel` |
| Scrolling List & Table | Sunken `#f5f4f0` pane, Motif-beveled scrollbar & `▲`/`▼` arrows; beveled table headers | selected row `--cde-select-bg` (`#45666b`) | `.cde-scrollpane`, `.cde-list`, `__item`, `.cde-scrollbar`, `__arrow`, `__track`, `__thumb`, `.cde-table-wrap`, `.cde-table` |
| MessageBox Dialog | Native `<dialog>` inside secondary active frame, `36px` symbol badge, `.cde-sep`, moated default button | modal `::backdrop` | `.cde-dialog`, `__body`, `__icon`, `__content`, `__actions` |
| CDE Front Panel | Docked bottom panel with ribbed drag handles, clock, icon slots, `▲`/`▼` subpanel drawer, 2×2 workspace grid (`One`–`Four`), lock/exit | workspace `aria-pressed`, drawer `aria-expanded` opens `.cde-subpanel` | `.cde-frontpanel-dock`, `.cde-frontpanel`, `.cde-fp__handle`, `__slot`, `__drawer-btn`, `__icon-btn`, `__clock`, `__switcher`, `__ws-grid`, `__ws-btn`, `__side-btn`, `__led`, `.cde-subpanel` |
| Icons & Badges | Restrained 22-color CDE palette (mostly grays + dynamic shadows) so icons read over colored panels | — | `.cde-icon`, `.cde-badge`, `--ok` |
| Mobile Nav | Below `760px`, `.cde-nav-toggle` reveals stacked menu bar groups; Front Panel wraps cleanly | `.cde-menubar.is-open` | `.cde-nav-toggle` |

### Markup cheatsheet (public API)
Every `.cde-*` class used in `example.html` is listed below. (`example.html` uses unprefixed `.obs-*` classes strictly for page layout, noted in its `<style>` comment.)

| Class / Pattern | Minimal markup |
|---|---|
| Workspace root | `<body class="cde"><div class="cde-desktop">…</div></body>` |
| Primary / Secondary Window | `<section class="cde-window cde-window--active"><div class="cde-window__inner"><header class="cde-window__titlebar"><button class="cde-window__wmenu"></button><span class="cde-window__title">App — File</span><button class="cde-window__min"></button><button class="cde-window__max"></button></header><div class="cde-window__body">…</div><div class="cde-window__status">…</div></div></section>` (add `.cde-window--secondary` and omit min/max for secondary windows) |
| Menu Bar (`Help` right) | `<nav class="cde-menubar"><button class="cde-btn cde-btn--sm cde-nav-toggle">☰ Menus</button><div class="cde-menubar__group"><button class="cde-menubar__item" aria-expanded="false"><span class="cde-mnemonic">F</span>ile</button><ul class="cde-menu" hidden><li class="cde-menu__tearoff"></li><li><button class="cde-menu__item"><span>New…</span><span class="cde-menu__accel">Ctrl+N</span></button></li><li class="cde-menu__sep"></li></ul></div><div class="cde-menubar__group cde-menubar__group--help">…</div></nav>` |
| Tool Bar & Separator | `<div class="cde-toolbar"><button class="cde-btn cde-btn--sm">New…</button><span class="cde-sep--v"></span><span class="cde-toolbar__spacer"><span class="cde-badge cde-badge--ok">OK</span></span></div>` / `<hr class="cde-sep">` |
| Buttons & Default Moat | `<div class="cde-btn-row"><span class="cde-btn-moat"><button class="cde-btn">OK</button></span><button class="cde-btn">Cancel</button></div>` (right-aligned by default; add `--start` or `--spread`) |
| Option Menu | `<div class="cde-option-menu"><select class="cde-option-menu__select"><option>Noise Diode</option></select><span class="cde-option-menu__bar" aria-hidden="true"></span></div>` |
| Tabs | `<div class="cde-tabs"><div class="cde-tabs__list" role="tablist"><button class="cde-tabs__tab" role="tab" aria-selected="true">Tab 1</button></div><div class="cde-tabs__panel" role="tabpanel">…</div></div>` |
| Scrolling List & Table | `<div class="cde-scrollpane"><ul class="cde-list"><li class="cde-list__item" aria-selected="true"><span>Item</span><span>Val</span></li></ul><div class="cde-scrollbar"><button class="cde-scrollbar__arrow">▲</button><div class="cde-scrollbar__track"><div class="cde-scrollbar__thumb"></div></div><button class="cde-scrollbar__arrow">▼</button></div></div>` / `<div class="cde-table-wrap"><table class="cde-table">…</table></div>` |
| MessageBox Dialog | `<dialog class="cde-dialog"><div class="cde-window cde-window--active cde-window--secondary"><div class="cde-window__inner"><header class="cde-window__titlebar">…</header><div class="cde-dialog__body"><div class="cde-dialog__icon">⊘</div><div class="cde-dialog__content"><p>…</p></div></div><hr class="cde-sep"><form method="dialog" class="cde-dialog__actions cde-btn-row">…</form></div></div></dialog>` |
| Front Panel & Subpanel | `<div class="cde-frontpanel-dock"><aside class="cde-frontpanel"><div class="cde-fp__handle"><button class="cde-fp__handle-btn"></button><div class="cde-fp__ribs"></div></div><div class="cde-fp__controls"><div class="cde-fp__slot"><button class="cde-fp__drawer-btn" aria-expanded="false">▲</button><div class="cde-subpanel" hidden><div class="cde-subpanel__hdr">Tools</div><div class="cde-subpanel__dropzone">Install Icon</div><ul class="cde-subpanel__list"><li><button class="cde-subpanel__item">Item</button></li></ul></div><button class="cde-fp__icon-btn">Tools</button></div><div class="cde-fp__switcher"><div class="cde-fp__side-col"><button class="cde-fp__side-btn">…</button><span class="cde-fp__led"></span></div><div class="cde-fp__ws-grid"><button class="cde-fp__ws-btn" aria-pressed="true">One</button>…</div><div class="cde-fp__side-col"><button class="cde-fp__side-btn">…</button></div></div></div></aside></div>` |
| Armed (pressed) button, static | `<button class="cde-btn cde-btn--armed">Apply</button>` (same sunken trough look as `:active`) |
| Cascade item & armed menu item | `<li><button class="cde-menu__item cde-menu__item--armed" aria-haspopup="true"><span>Sort By</span><span class="cde-menu__cascade" aria-hidden="true"></span></button></li>` |
| In-flow menu / open option list | `<ul class="cde-menu cde-menu--static" role="listbox">…</ul>` (draws a pull-down or option-menu popup statically, e.g. for docs) |
| Scale (XmScale slider) | `<div class="cde-scale"><output class="cde-scale__value" for="gain">42</output><input class="cde-scale__input" id="gain" type="range" min="0" max="100" value="42"><div class="cde-scale__ticks" aria-hidden="true"><span>0</span><span>100</span></div></div>` |

### Content patterns (a)–(f)
- **(a) Key–value rows:** `<dl class="cde-kv"><div class="cde-kv__row"><dt class="cde-kv__key">Elevation</dt><dd class="cde-kv__val">1,742 m ASL</dd></div></dl>`
- **(b) Price list (prices strictly at body size `14px`, never caption size):** `<ul class="cde-pricelist"><li class="cde-pricelist__item"><div class="cde-pricelist__info"><span class="cde-pricelist__name">Solar Flux Sweep</span><span class="cde-pricelist__desc">30-minute transit.</span></div><span class="cde-pricelist__price">$140</span></li></ul>`
- **(c) Hero with side facts (stacks facts directly below `<h1>` before later sections on mobile):** `<section class="cde-hero"><div class="cde-hero__main"><h1>Title</h1><p class="cde-hero__lead">…</p></div><aside class="cde-hero__facts"><h2 class="cde-hero__facts-title">Quick Facts</h2><dl class="cde-kv">…</dl></aside></section>`
- **(d) Semantic address & footer:** Place `<address class="cde-address">` inside a window panel with full selectable text on `tel:`/`mailto:` links (`<a class="cde-address__link" href="tel:+13035550194">+1 (303) 555-0194</a>`); terminate the primary window with a compact etched `.cde-footer` bar beneath `.cde-window__status`.
- **(e) Required fields & inline errors:** Include `<p class="cde-legend"><span class="cde-req">*</span> Required field</p>`, native `required` on inputs (`aria-required` only on custom ARIA widgets), `aria-invalid="true"` + `aria-describedby` linking to `<p class="cde-error" role="alert"><span>⊘</span><span>Message</span></p>`.
- **(f) Option groups (mandatory `16px` gap enforced in CSS):** `<fieldset class="cde-optgroup"><legend class="cde-optgroup__legend">Band</legend><div class="cde-optgroup__items cde-optgroup__items--stack"><label class="cde-radio"><input type="radio" name="b"><span>L-Band</span></label></div></fieldset>`

## Voice & copy

- **Capitalisation scope:**
  - *UI labels* (window titles, menu items, push buttons, tab labels, option-group legends): **Title Case** (`Schedule Run`, `Calibration Mode`, `Helios : Telemetry Error`, CDE Rule `bg`).
  - *Window title separators:* Use `Application — Document` (spaced hyphen/em-dash) for primary windows with a loaded file/context (Rule `bj`), and `Application : Dialog Title` (spaced colon) for secondary/pop-up windows (Rule `bi`).
  - *Page headings & body sentences:* Sentence case for prose, descriptions, status bar notes, and error text.
- **Ellipsis rule (explicit scope):** Append `…` ONLY to commands and menu items that open a dialog or secondary window requiring further user input (`New Calibration Run…`, `Book Calibration…`, `Exit Session…`). Never put `…` on direct navigation links, tabs, or immediate actions (`Observing Tariffs`, `Reset`, `Cancel`).
- **Standard dialog button vocabulary (Rule `cr`):** Prefer a specific verb (`Schedule Run`, `Retry`, `Logout`) over generic `OK` when it clarifies the action; pair `Apply` with `OK` or a command button (Rule `dn`); always include `Cancel` on destructive warnings (Rule `6-18`) and `Help` on the far right.
- **Error messages (three-part CDE structure, Rule `gd`):** State (1) what failed, (2) why it failed in plain non-Unix language (Rule `gc` — never dump raw `errno` strings), and (3) what action resolves it.

## Interaction principles

- **User control & non-blocking dialogs:** Keep secondary windows modeless where practical; never block the rest of the workspace unless state integrity demands it (Rule `eu`).
- **Predictable focus:** Every active window has exactly one focused control; hide inactive text carets so keyboard focus is instantly scannable.
- **Direct manipulation & drop zones:** Icons represent manipulable objects (`Install Icon` drop target in Front Panel subpanels); decorative illustrations should not mimic desktop icons (Rule `ey`).
- **Redundant toolbars:** Every toolbar icon mirrors an existing menu bar command and dims in lockstep when unavailable (Rules `fe`, `ff`).
- **Safe defaults:** Place the recessed default-button moat around the most likely non-destructive action (`Schedule Run`, `Retry`, `Cancel` on logout confirmations).
- **Keyboard mnemonics & accelerators:** Underline one mnemonic character per menu/button and display right-aligned shortcut keys inside pull-down menus.
- **Graceful dimming:** Keep temporarily unavailable controls visible and embossed-disabled rather than removing them abruptly (Rule `cs`).

## Adapting to a modern website

- **Web additions (explicitly bounded):** Original Motif lacked pointer hover feedback and touch targets. Here, hover is restricted to subtle bevel framing on menu items and a `3%` brightness lift on push buttons (never glows or animations); touch/click controls keep ≥ `30px` height and mobile inputs scale to `16px` to prevent viewport zoom.
- **Responsive layout:** Below `760px`, multi-column forms collapse labels above fields, the hero stacks Side Facts immediately beneath `<h1>`, the Menu Bar collapses behind `.cde-nav-toggle`, and the Front Panel wraps into a tidy full-width dock without horizontal scroll.
- **Accessibility:** All text/surface pairs exceed WCAG AA (`11.5:1` black on putty, `6.1:1` white on dusty mauve, `8.1:1` crimson error on rose well). Native `<dialog>`, `<fieldset>`, `<button>`, `<input>`, and `<select>` preserve screen-reader semantics, `2px` high-contrast `:focus-visible` outlines remain unclipped, and `prefers-reduced-motion` disables transitions.
- **Scope:** Apply the full window + Front Panel shell for retro workstation portfolios, dashboards, or documentation portals; use just the putty/mauve bevel palette and Motif form widgets when adding subtle Unix character to an ordinary site.

## Common mistakes

| Mistake | Fix |
|---|---|
| Rounding button or window corners (`border-radius: 4px`) | Motif/CDE chrome is strictly square (`--cde-radius: 0px`) with crisp `2px` chiseled bevels |
| Putting `Help` immediately after `Options` on the left | Always push `Help` to the far right edge of `.cde-menubar` (`.cde-menubar__group--help`) |
| Using circular radio buttons or modern dropdown chevrons | Use rotated **diamond radio buttons** (`.cde-radio`) and the raised **horizontal bar** option menu (`.cde-option-menu__bar`) |
| Dropping a flat modern shadow or CSS gradient on windows | Build depth strictly from `2px` top/left light and bottom/right dark bevel pairs + `6px` outer `dtwm` border |
| Giving secondary dialogs Minimize/Maximize buttons | Secondary windows (`--secondary`) show only Window Menu `[—]` and Title unless explicitly resizable (Rule `ad`) |
| Making the default button blue instead of moated | Wrap the default button in Motif's sunken `.cde-btn-moat` trough |
| Setting prices in small muted caption text | Price tags (`.cde-pricelist__price`) must stay at full body size (`14px`) with tabular numerals |
| Using `100vh` on `html`/`body` or desktop wrappers | Let content determine height; never lock wrappers with `vh`/`dvh`/`svh` |

## Legal

All guidance here is written in original prose paraphrasing the public CDE and OSF/Motif style specifications. Do not copy verbatim text, XPM/XBM bitmaps, or vendor logos from The Open Group, Sun, HP, IBM, or DEC, and do not redistribute proprietary Helvetica or Lucida font files (**Arimo** is Apache 2.0; **IBM Plex Mono** is SIL OFL). Credit sites built with this skill as "inspired by CDE / OSF Motif (1996)" without implying affiliation or endorsement.
