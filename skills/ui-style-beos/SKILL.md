---
name: ui-style-beos
description: Use when styling, theming or branding a website/app to look like BeOS R4 (Be Inc., 1999) — e.g. "BeOS look", "BeOS R4 UI", "Haiku / BeOS yellow tab window", "BeOS Deskbar", "1999 multimedia workstation GUI".
---

# BeOS R4 (Be Inc., 1999)

## Overview

BeOS R4 (and R4.5 "Genki") is Be Inc.'s sleek 1999 multithreaded media operating system. Unlike the heavy full-width title bars of Windows 95 or the pinstripes of Mac OS, BeOS R4 is instantly recognizable for its **partial-width golden yellow title tabs (`#f8c800`) sitting above crisp machined light-grey (`#d8d8d8`) window frames**, its **electric cobalt blue keyboard focus borders (`#0000e5`)**, its **top-right Deskbar** with live clock and application list, **recessed double-framed default buttons**, and **alerts with a `#b8b8b8` left vertical stripe**.
Source: [BeOS User Interface Guidelines (The Be Book, 1999) on aresluna.org](https://aresluna.org/ui-style-guides/BeOS/BeOS%20User%20Interface%20Guidelines%20(1999)/index.html).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/beos/`), since every `ui-style-*` skill ships files with the same names.
2. Load `tokens.css` first (which imports Arimo and IBM Plex Mono from Google Fonts and declares `color-scheme: light`), then `components.css`.
3. Add `class="beos"` on `<body>` for the classic BeOS R4 blue-teal desktop (`#336698`). Optional: set `data-workspace="neutral"` on `<html>` for a neutral slate-grey desktop backdrop (`#8d969e`).
4. **Read `example.html` before building** to inspect the exact markup for yellow/grey window tabs, Deskbar, inside-window menu bars, tabs, sliders, Tracker-style tables, forms, and `BAlert` dialogs.

Files: `tokens.css` (`--beos-*`), `components.css` (`.beos-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| Desktop backdrop | `#336698` (`--beos-desktop`) | observed (classic BeOS R4 teal-blue) |
| Window chrome / panel | `#d8d8d8` (`--beos-panel`) | observed (`B_PANEL_BACKGROUND_COLOR`) |
| Document / input surface | `#ffffff` (`--beos-surface`) | observed (`FilePanelParts.gif`, `5.png`) |
| Active title tab | `#f8c800` fill, `#f8f850` hi, `#b08000` lo | observed (`DocumentLook.gif`, `4.png`) |
| Inactive title tab | `#e8e8e8` fill, `#505050` text | observed (`FloaterSubOn.gif`) |
| Keyboard focus / accent | `#0000e5` focus / `#1850b8` checks & links | observed (`FilePanelParts.gif`, adapted) |
| Button face / border | `#e8e8e8` fill, `1px #606060`, `2px` radius | observed (`1.png`, `5.png`) |
| Alert left stripe | `#b8b8b8`, `44px` wide | observed (`1.png`, `Alert.gif`) |
| Font stack | Arimo (for Swis721 BT) + IBM Plex Mono (for Courier10) | freely licensed web substitutes |

## Typography

- **Original system fonts:** Bitstream **Swis721 BT** (a clean neo-grotesque Helvetica relative) in Regular (`12px`–`13px`) for menus, labels, buttons, and small floating tabs, and Bold (`13px`–`14px`) for large document/titled tabs and `BBox` group headers; **Courier10 BT** for fixed-width code, timecodes, and file metrics. Never instruct embedding proprietary Bitstream fonts.
- **Web substitutes:** **Arimo** (400, 600, 700; Apache 2.0) closely matches Swis721 BT's clean grotesque proportions; **IBM Plex Mono** (400, 600; OFL) handles monospace readouts, prices, and Deskbar time.
- **Role sizes:** Large window tab `13px` bold; small floating tab `12px` regular; menu bar & form labels `13px`; body text & price values `14px`; hero `<h1>` `clamp(20px, 2.8vw, 28px)` bold; small metadata/captions `12px` (`--beos-text-xs`).

## Colour

| Role | Hex / Token | Usage |
|---|---|---|
| Desktop workspace | `#336698` (`--beos-desktop`) | Classic blue-teal workspace behind floating windows |
| Panel chrome | `#d8d8d8` (`--beos-panel`) | Window interiors, menu bars, column headers, Deskbar |
| Document / field canvas | `#ffffff` (`--beos-surface`) | White content views, text fields, tables, hero card |
| Primary / muted ink | `#000000` / `#4a4a4a` | Sharp black UI copy; `#4a4a4a` maintains ≥ 5.8:1 contrast on `#d8d8d8` |
| Disabled ink / face | `#787878` / `#e2e2e2` | Soft mid-grey disabled buttons (`Revert` in `5.png`) |
| Active / inactive tab | `#f8c800` / `#e8e8e8` | Only the frontmost normal window (and its floating palettes) carries the golden yellow tab |
| Bevel ramp | `#ffffff` → `#d8d8d8` → `#989898` → `#606060` | Lighter, flatter 1px machined bevels than Windows 95 (no stark `#000000` outer frames) |
| Focus & controls | `#0000e5` / `#1850b8` | Electric cobalt blue outline on focused fields; blue checkmarks & radio dots |
| Validation error | `#b00020` on `#fff2f2` / `#d8d8d8` | High-contrast red inline error copy and invalid field border |

- **How BeOS 3D bevels work:** A thick window frame (`5px`) stacks a `1px #989898` outer edge, `1px #ffffff` top-left highlight, `#d8d8d8` body band, and `1px #808080`/`#606060` outer shadow. Controls use `1px #606060` outlines with `1px #ffffff` top-left and `1px #b8b8b8` bottom-right inner bevels—never heavy black borders or blurred modern drop shadows.

## Layout & spacing

- **Window looks (guide Ch. 1):** Choose from six defined looks: **Document** (thick `5px` frame, large `24px` yellow tab, bottom-right stippled resize box), **Titled** (thick `5px` frame, large tab, resize corner), **Floating** (thin `3px` frame, small `19px` tab, usually close-box only), **Modal** (thick `5px` frame, no tab, no resize), **Bordered** (`1px` line, no tab), and **No Border**.
- **Tab placement:** Partial-width title tabs sit flush at the top-left of the window frame (`margin-bottom: -1px` so the yellow/grey fill joins seamlessly into the frame). Secondary stacked windows may shift their tab horizontally (`.beos-window--tab-shifted`) to emulate Shift-dragging a tab so titles never overlap.
- **Internal rhythm:** Window body padding `14px`; gap between controls `10px`; buttons `min-width: 78px`, `min-height: 29px` (`36px` on mobile), right-aligned in `.beos-buttons` (`10px` gap); etched `BBox` group boxes add `12px` inner padding and `14px` bottom margin.
- **Option-group spacing:** Always enforce `16px` (`--beos-option-gap`) between a checkbox/radio `.beos-options` group and the next field or control.

## Components

### Heading & title-tab semantics rule (unambiguous)

- **Main page `<h1>` lives inside the primary window's hero body** (`.beos-hero__title`), so the main headline displays at full readable scale independent of narrow title-tab chrome; the primary window's title tab uses `<span class="beos-tab__title">` (decorative chrome label).
- **Secondary windows and floating palettes** use `<h2 class="beos-tab__title">` inside their title tabs as their section heading. `example.html` follows this rule strictly.

| Component | Look | States | Class |
|---|---|---|---|
| Desktop / Workspace | `#336698` backdrop (`[data-workspace="neutral"]` optional) | — | `.beos`, `.beos-skip` |
| Deskbar | Top-right `#d8d8d8` panel, 4-tile mark, live clock, running window list | active row recessed `#c8c8c8` | `.beos-deskbar`, `__top`, `__brand`, `__mark`, `__clock`, `__list`, `__item`, `__swatch` |
| Mobile Nav | Compact top Deskbar strip shown ≤ `760px` | focus ring `#0000e5` | `.beos-mobilenav`, `__links`, `__link` |
| Window & Title Tab | Partial-width `#f8c800` yellow tab (close box left, double-square zoom right) above `5px` thick or `3px` thin frame + resize box | active yellow vs `.beos-window--inactive` grey tab | `.beos-window`, `--floating`, `--bordered`, `--inactive`, `--tab-shifted`, `.beos-tab`, `__close`, `__zoom`, `__title`, `.beos-window__frame`, `__inner`, `__body`, `.beos-resize-box` |
| Menu Bar & Pop-up | Horizontal bar inside window top; beveled dropdown with shortcuts | hover/open `#b8c8dc`; focus `#0000e5` | `.beos-menubar`, `__item`, `.beos-menuwrap`, `.beos-menu`, `__item`, `__shortcut`, `__sep` |
| Button & Default | `#e8e8e8` beveled face, `2px` corners; default sits in recessed double-frame | hover `#f8f8f8`; pressed `#c8c8c8`; disabled `#787878` | `.beos-btn`, `--default`, `--default-solo`, `.beos-btn-default-wrap`, `.beos-buttons`, `--start` |
| Text / Date / Time / Select | White inset box (`text`, `email`, `tel`, `date`, `time`, `datetime-local`, `textarea`); beveled `<select>` | focus `1px–2px #0000e5`; invalid `#b00020` on `#fff2f2` | `.beos-field-row`, `.beos-label`, `.beos-field`, `.beos-select`, `.beos-req`, `.beos-legend-note`, `.beos-error` |
| Checkbox & Radio | White inset `15px` square / circle with crisp `#1850b8` blue check / dot | checked, focus `#0000e5`, disabled | `.beos-options`, `--inline`, `.beos-option`, `.beos-check`, `.beos-radio` |
| Slider (`BSlider`) | Dark `#505050` recessed track, tick marks underneath, 3-dot beveled thumb | focus `#0000e5` | `.beos-slider-group`, `__top`, `__val`, `.beos-slider`, `.beos-slider-ticks`, `.beos-slider-limits` |
| Group Box & Rule | Etched double-bevel frame with bold legend; `2px` etched divider | — | `.beos-groupbox`, `__legend`, `.beos-rule` |
| Tabs (`BTabView`) | Folder-style top tabs joining flush into `#d8d8d8` card | `[aria-selected="true"]` flush & bold | `.beos-tabs__bar`, `.beos-tabs__tab`, `.beos-tabs__panel` |
| Table & Scrollbar | Tracker-style headers (sorted column underlined), double-arrow scrollbar (`▲▼` top & bottom) + 3-dimple thumb + status strip | row hover / `.is-selected` `#b8c8dc` | `.beos-scrollpane`, `__viewport`, `__footer`, `.beos-table`, `.beos-scrollbar`, `__btn`, `__track`, `__thumb` |
| Alert (`BAlert`) | Modal `<dialog>`, no tab, `44px` `#b8b8b8` left stripe, isometric `!` icon straddling seam | modal backdrop, default double-frame | `.beos-alert`, `__inner`, `__strip`, `__icon`, `__icon-bar`, `__icon-dot`, `__content`, `__title`, `__msg` |
| Content Patterns | Hero + side facts (c), key-value rows (a), body-size price list (b), semantic `<address>` (d), badge, Tracker footer | — | `.beos-hero`, `.beos-kv`, `.beos-pricelist`, `.beos-address`, `.beos-badge`, `.beos-status-dot`, `.beos-footer` |

### Markup cheatsheet (public API)

Every prefixed `.beos-*` class used in `example.html` (unprefixed classes are strictly page layout):

| Class(es) | Minimal markup |
|---|---|
| `.beos`, `.beos-skip` | `<body class="beos"><a class="beos-skip" href="#main">Skip to content</a>…</body>` |
| `.beos-mobilenav` | `<nav class="beos-mobilenav"><span class="beos-deskbar__brand">…</span><div class="beos-mobilenav__links"><a class="beos-mobilenav__link" href="#a">Studio</a></div></nav>` |
| `.beos-deskbar` | `<nav class="beos-deskbar"><div class="beos-deskbar__top"><button class="beos-deskbar__brand"><span class="beos-deskbar__mark"><i></i><i></i><i></i><i></i></span>Desk</button><time class="beos-deskbar__clock">10:15 AM</time></div><ul class="beos-deskbar__list"><li><button class="beos-deskbar__item is-active"><span class="beos-deskbar__swatch"></span>App</button></li></ul></nav>` |
| `.beos-window`, `.beos-tab` | `<section class="beos-window"><div class="beos-window__tabrow"><div class="beos-tab"><button class="beos-tab__close" aria-label="Close"></button><span class="beos-tab__title">Title</span><button class="beos-tab__zoom" aria-label="Zoom"></button></div></div><div class="beos-window__frame"><div class="beos-window__inner"><div class="beos-window__body">…</div><span class="beos-resize-box" aria-hidden="true"></span></div></div></section>` (modifiers: `.beos-window--inactive`, `.beos-window--floating`, `.beos-window--bordered`, `.beos-window--tab-shifted`) |
| `.beos-menubar`, `.beos-menu` | `<div class="beos-menubar" role="menubar"><div class="beos-menuwrap"><button class="beos-menubar__item" aria-expanded="false">File</button><ul class="beos-menu" role="menu" hidden><li><button class="beos-menu__item" role="menuitem">Save… <span class="beos-menu__shortcut">Alt+S</span></button></li><li class="beos-menu__sep"></li></ul></div></div>` |
| `.beos-buttons`, `.beos-btn` | `<div class="beos-buttons"><button class="beos-btn">Cancel</button><span class="beos-btn-default-wrap"><button class="beos-btn beos-btn--default">Save</button></span></div>` (right-aligned by default; add `.beos-buttons--start` for left alignment) |
| `.beos-hero` (c) | `<header class="beos-hero"><div><p class="beos-hero__kicker">Location</p><h1 class="beos-hero__title">Brand</h1><p class="beos-hero__lead">Summary</p></div><aside class="beos-hero__facts"><h2 class="beos-hero__facts-title">Hours</h2><dl class="beos-kv">…</dl></aside></header>` |
| `.beos-kv` (a) | `<dl class="beos-kv"><dt>Hours</dt><dd>Mon–Sat, 08:00–22:00</dd></dl>` |
| `.beos-pricelist` (b) | `<ul class="beos-pricelist"><li class="beos-pricelist__row"><span class="beos-pricelist__name">Mastering</span><span class="beos-pricelist__desc">24-bit PCM</span><span class="beos-pricelist__price">$185 / hr</span></li></ul>` (price is always body size `14px`) |
| `.beos-address` (d) | `<address class="beos-address"><span class="beos-address__line">800 El Camino Real</span><a class="beos-address__link" href="tel:+16505550194">+1 (650) 555-0194</a></address>` |
| `.beos-field-row` (e) | `<p class="beos-legend-note"><span class="beos-req">*</span> Required field</p><div class="beos-field-row"><label class="beos-label" for="f">Name <span class="beos-req">*</span></label><input id="f" class="beos-field" required aria-invalid="true" aria-describedby="e"><p id="e" class="beos-error">Enter a name.</p></div>` |
| `.beos-options` (f) | `<div class="beos-options beos-options--inline"><label class="beos-option"><input class="beos-check" type="checkbox"> Sync</label><label class="beos-option"><input class="beos-radio" type="radio" name="r"> WAV</label></div>` (enforces `16px` bottom gap before next field) |
| `.beos-groupbox`, `.beos-rule` | `<fieldset class="beos-groupbox"><legend class="beos-groupbox__legend">Group</legend>…<hr class="beos-rule"></fieldset>` |
| `.beos-slider` | `<div class="beos-slider-group"><div class="beos-slider-group__top"><label class="beos-label">Trim</label><span class="beos-slider-group__val">82 dB</span></div><input class="beos-slider" type="range"><div class="beos-slider-ticks"><span></span><span></span></div><div class="beos-slider-limits"><span>Low</span><span>High</span></div></div>` |
| `.beos-tabs` | `<div class="beos-tabs__bar" role="tablist"><button class="beos-tabs__tab" role="tab" aria-selected="true">Rates</button></div><div class="beos-tabs__panel" role="tabpanel">…</div>` |
| `.beos-scrollpane`, `.beos-table` | `<div class="beos-scrollpane"><div class="beos-scrollpane__viewport"><table class="beos-table"><thead><tr><th class="is-sorted">Modified</th></tr></thead><tbody><tr class="is-selected"><td>File</td></tr></tbody></table></div><div class="beos-scrollbar" aria-hidden="true"><span class="beos-scrollbar__btn">▲</span><div class="beos-scrollbar__track"><div class="beos-scrollbar__thumb"><i></i><i></i><i></i></div></div><span class="beos-scrollbar__btn">▼</span></div><div class="beos-scrollpane__footer"><span>5 items</span></div></div>` |
| `.beos-alert` | `<dialog class="beos-alert"><div class="beos-alert__inner"><div class="beos-alert__strip"><div class="beos-alert__icon"><span class="beos-alert__icon-bar"></span><span class="beos-alert__icon-dot"></span></div></div><div class="beos-alert__content"><h2 class="beos-alert__title">Title</h2><p class="beos-alert__msg">Question?</p></div></div></dialog>` |
| `.beos-btn.is-pressed` | `<button class="beos-btn is-pressed">Play</button>` (static pressed face, same as `:active`) |
| Menu row states: `.is-highlighted`, `:disabled`, `[aria-checked]`, `.beos-menu__arrow` | `<li role="none"><button class="beos-menu__item is-highlighted" role="menuitem" aria-haspopup="true">Recent <span class="beos-menu__arrow" aria-hidden="true"></span></button></li>` / `<button class="beos-menu__item" role="menuitemradio" aria-checked="true">WAV</button>` / `<button class="beos-menu__item" role="menuitem" disabled>Paste</button>` |
| `.beos-icon`, `--mini` | `<svg class="beos-icon" viewBox="0 0 32 32" aria-hidden="true">…</svg>` (32px Tracker icon, black outline, hard drop shadow; `--mini` = 16px) |
| `.beos-badge`, `.beos-footer` | `<span class="beos-badge"><span class="beos-status-dot"></span>Ready</span>` / `<footer class="beos-footer"><span>Brand</span><span>Status</span></footer>` |

## Voice & copy

- **Window title tabs:** Use the document leaf name (`Master Reel 04`), the single-window app name (`Keyboard`), or the specific noun a floating palette edits (`Pen`, `Studio Contact`)—never vague titles like "Tools" or "Controls" (WindowsUse.html). Unsaved documents increment as `Untitled 1`, `Untitled 2`.
- **Capitalisation scope:** Use **Title Case** for window tabs, menu items, group-box legends, and button verbs (`Book Session`, `Save As…`, `Don't Save`); use **sentence case** for inline form helper text, validation errors, slider labels (`Delay until key repeat`), and alert body prose.
- **Ellipsis (`…`) scope:** Append `…` **only** to menu commands or buttons that open a secondary window or alert requiring further input (`Book a Bay…`, `Reset…`, `Save As…`). Never put `…` on in-page anchor links or immediate toggle actions.
- **Alert prose:** State the exact consequence in one crisp question naming the document in quotes (`Save changes to the document "Untitled 2"?`), and label buttons with specific verbs (`Cancel`, `Don't Save`, `Save`) instead of vague `Yes`/`No`.

## Interaction principles

- **Direct, responsive manipulation:** Controls run asynchronously (`B_ASYNCHRONOUS_CONTROLS`) and windows redraw dynamically on resize rather than showing sluggish wireframes.
- **One active focus context:** Only the active normal window (plus its scoped floating palettes) wears the golden yellow `#f8c800` tab; inactive windows recede to neutral `#e8e8e8` grey tabs so attention is effortless.
- **Shift-draggable, clutter-free tabs:** Partial-width tabs let overlapping windows stack without hiding each other's titles; double-clicking a tab hides a normal window.
- **Scoped floats & restrained modals:** Floating palettes belong to their parent window's scope (never system-wide); reserve `BAlert` modals for immediate, blocking decisions with an unmistakable default button.
- **Predictable drag-and-drop feedback:** Indicate draggable objects on hover, outline drop targets cleanly, move within the same view and copy across views, and never steal window activation on drop.
- **Preserve user layout:** Remember window position and state; closing an app's last content window cleanly ends the session.

## Adapting to a modern website

- **Responsive stacking:** Collapse the desktop + right Deskbar rail into a single column below `860px`, reveal `.beos-mobilenav` below `760px`, stack `.beos-hero` so side facts (hours/status) appear directly under the hero headline before other sections, and bump form inputs to `16px` and buttons to `≥ 36px` tall on touch screens.
- **Web additions (bounded):** BeOS R4 had minimal hover feedback on push buttons and no mobile viewport. This stylesheet adds subtle hover tinting (`#f8f8f8` on buttons, `#b8c8dc` on menus/rows) and `2px solid #0000e5` `:focus-visible` outlines for keyboard accessibility—never glow effects or spring animations.
- **Accessibility:** `#000000` on `#ffffff` (21:1), `#000000` on `#d8d8d8` (14.6:1), `#000000` on `#f8c800` (13.3:1), and `#4a4a4a` on `#d8d8d8` (6.1:1) all exceed WCAG AA. Use native `<button>`, `<dialog>`, `<address>`, `<fieldset>`, `aria-invalid`, and `aria-describedby`. Respect `prefers-reduced-motion`.
- **Full desktop vs accents:** Use the full `#336698` desktop + Deskbar for portfolios, studios, and nostalgic web apps; for content-heavy sites, use `[data-workspace="neutral"]` or place a single yellow-tabbed `.beos-window` as the page shell.

## Common mistakes

| Mistake | Fix |
|---|---|
| Drawing a full-width yellow title bar across the window | BeOS title tabs are **partial-width** tabs projecting **above** the top-left of the window frame |
| Using Windows 95 black outer borders (`#000`) and thick `2px` bevels | Use BeOS's lighter, flatter `#989898`/`#606060`/`#ffffff` machined grey bevels (`#d8d8d8` panel) |
| Coloring every window tab yellow at once | Keep only the active window (and its floating palette) `#f8c800`; inactive windows use `#e8e8e8` tabs |
| Putting a title tab on a `BAlert` dialog or omitting the left stripe | `BAlert` has **no title tab**, a thick modal frame, and a `#b8b8b8` left stripe with the icon straddling the seam |
| Omitting the double-frame around the default button | Wrap the primary action button in `.beos-btn-default-wrap` (recessed double-frame groove) |
| Making prices tiny caption text or dropping option-group spacing | Keep `.beos-pricelist__price` at body size (`14px`) and enforce `16px` below `.beos-options` |

## Legal

All guidance here is paraphrased in original words; do not copy text from *The Be Book* or reuse Be Inc.'s trademarked Be leaf logo, system bitmaps, or proprietary Bitstream fonts (Swis721 BT, Courier10 BT). Arimo (Apache 2.0) and IBM Plex Mono (SIL OFL) are freely licensed web substitutes. Describe work built with this skill as "inspired by BeOS R4 (1999)" and never imply affiliation with or endorsement by Be Inc., Access Co., or Haiku, Inc.
