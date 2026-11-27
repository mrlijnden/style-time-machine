---
name: ui-style-open-look
description: Use when styling, theming or branding a website/app to look like OPEN LOOK (Sun Microsystems / AT&T OpenWindows, 1989–1990) — e.g. "OPEN LOOK style", "Sun OpenWindows UI", "pushpin popup window", "pill buttons with double ring", "cable elevator scrollbar", "1990 Unix workstation GUI".
---

# OPEN LOOK (Sun / AT&T, 1989–1990)

## Overview

OPEN LOOK is the strikingly sculptural Unix workstation GUI designed by Sun Microsystems and AT&T (building on Xerox's pioneering work). Unlike Windows or Mac, OPEN LOOK is immediately recognizable for its **50% stippled halftone workspace**, **pill-shaped rounded buttons (`border-radius: 999px`) with a double-ring outline on default actions**, **L-shaped corner resize handles on base windows**, **pushpins (`📌`) that physically pin pop-up windows and menus**, **rectangular exclusive/non-exclusive setting tiles**, **dithered drop-shadow menus**, and **cable-and-elevator scrollbars**.
Source: [OPEN LOOK Application Style Guidelines (1990) on aresluna.org](https://aresluna.org/ui-style-guides/OPEN%20LOOK/Open%20Look%20Graphical%20User%20Interface%20Application%20Style%20Guidelines%20(1990).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/open-look/`). `tokens.css` loads IBM Plex Sans and IBM Plex Mono from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="ol"` on `<body>`. Default is the crisp 1989 1-bit monochrome workstation look (`#FFFFFF` windows on stippled grey workspace); set `data-theme="3d"` on `<html>` for the 1990 OpenWindows 3D grey variant (`#D8D8D8` chiseled chrome).
4. **Read `example.html` before building.** It showcases a Base Window with L-shaped resize corners and pill menu buttons, a pinnable Property/Pop-up Window with inverted black title bar and interactive Pushpin, Exclusive & Non-Exclusive Setting tiles, an Abbreviated Menu Button, a Hierarchical Scrolling List with Cable-and-Elevator Scrollbar, a Halftone-Shadow Pop-up Menu, Underlined Text Fields, and a Double-Bordered Notice dialog.

Files: `tokens.css` (`--ol-*`), `components.css`, `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| Workspace | 2×2 halftone stipple (`#C8C8C8` / `#FFFFFF`) | observed (Plate 1) |
| Window surface / ink | `#FFFFFF` / `#000000` (3D mode `#E0E0E0`) | observed |
| Active pop-up header | `#000000` fill, `#FFFFFF` bold text | observed (Plate 1) |
| Button shape | Pill (`999px` radius), `1px #000` + `1px` bottom-right shadow | observed (Plates 1, 3, 5) |
| Default button | Double pill outline (`1px` outer + `2px` white gap + `1px` inner) | observed (Plates 1, 5) |
| Setting tiles | Sharp rectangular `0px` radius; selected = `2px solid #000` border | observed (Plate 1) |
| Menu drop shadow | 6px offset halftone stipple pattern (never Gaussian blur) | observed (Plates 2, 3, 5) |
| Font | IBM Plex Sans (for Lucida Sans) + IBM Plex Mono (document panes) | web substitute |
| Notice box | Double `1px #000` frame + stippled shadow | observed (Plate 5) |

## Typography

- **Original:** Lucida Sans (Bigelow & Holmes) in Regular and Bold for all window headers, pill buttons, menus, and setting tiles; fixed-width Lucida Typewriter for text editing panes.
- **Web substitute:** **IBM Plex Sans** (400/600/700, OFL) for UI controls, bold window titles, and copy; **IBM Plex Mono** (400/600, OFL) for text-edit panes and technical metadata.
- **Roles:** Base window title 15px bold centered; pop-up window title 14px bold white on black; pill buttons and settings 13–14px regular; bold right-aligned form labels (`Font:`, `Size:`, `File Name:`) 14px bold.

## Colour

| Role | 1989 Monochrome (default) | 1990 3D Grey (`data-theme="3d"`) |
|---|---|---|
| Workspace | 50% monochrome stipple (`#B8B8B8` / `#FFFFFF`) | Soft Sun slate-grey (`#98AAB8` stipple) |
| Window / control face | `#FFFFFF` | `#DEDEDE` (document pane `#FFFFFF`) |
| Primary ink / borders | `#000000` | `#000000` (bevels `#FFFFFF` / `#7A7A7A`) |
| Inverted header / selected pill | `#000000` fill, `#FFFFFF` text | `#000000` fill, `#FFFFFF` text |
| Halftone drop shadow | 2×2 black/transparent checkerboard | 2×2 dark charcoal checkerboard |

- **No Gaussian drop shadows, no neon glows, no gradients.** Depth is communicated strictly through crisp 1px lines, stippled halftone shadows, double outlines, and solid black inversion.

## Layout & spacing

- **Workspace & Windows:** Present content inside crisp **Base Windows** floating over the stippled workspace (`max-width: 1020px`), with secondary inspectors or forms styled as **Pop-up / Property Windows** with pushpins.
- **Control Area:** Immediately beneath the Base Window header sits a horizontal bar of pill-shaped menu buttons (`8px` gap) above a `1px` separator rule.
- **Property Sheets:** Align bold right-justified labels (`120px` column) directly beside controls (`8px` gap), with centered pill command buttons (`Apply` double-ringed default, `Reset`) at the bottom.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Base Window | 1px `#000` box, **L-shaped corner resize handles**, `[▾]` window button left, centered bold title | — | `.ol-window`, `__hdr`, `__wmenu`, `__title`, `__controls`, `__body`, `__corner` |
| Pop-up / Property Window | Crisp 1px `#000` box, **solid black header**, **interactive Pushpin** on left | pinned/unpinned (`aria-pressed`) | `.ol-popup`, `__hdr`, `__title`, `__body`, `.ol-pin` |
| Pill Button | Full pill (`999px`), 1px `#000` border + 1px lower-right shadow; `▾` for menu buttons | pressed = solid `#000` invert; default = **double pill ring** | `.ol-btn`, `--default`, `--menu`, `.ol-buttons` |
| Abbreviated Menu Button | Small square `[▾]` button beside current text value | pressed invert | `.ol-abbrev`, `__btn`, `__val` |
| Exclusive Settings | Joined rectangular cells (`8 \| 10 \| 12`), no gap between options | selected (`aria-pressed="true"`) = `2px solid #000` inset border | `.ol-exclusive`, `__opt` |
| Non-Exclusive Settings | Separated rectangular tiles (`Bold`, `Italic`) | checked = `2px solid #000` inset border | `.ol-nonexclusive`, `__opt` |
| Check Box | Square 1px `#000` box with crisp check mark | checked | `.ol-check`, `.ol-option` |
| Underlined Text Field | Crisp 1px bottom line only (`File Name: Document1`), bold colon label | focus = 2px underline | `.ol-field-row`, `.ol-label`, `.ol-field`, `.ol-error` |
| Scrolling List + Cable Scrollbar | Bordered white pane, optional bold parent header + `◆` bullet, **cable-and-elevator scrollbar** on right | selected = solid `#000` row | `.ol-scrollpane`, `.ol-list`, `__hdr`, `__item`, `.ol-scrollbar`, `__anchor`, `__cable`, `__elevator` |
| Halftone Pop-up Menu | 1px `#000` white box + **stippled drop shadow**, pushpin + bold title, `▷` submenus | default = pill outline; hover/active = solid `#000` pill | `.ol-menu` (`<dialog>`), `__hdr`, `__item`, `__sep` |
| Notice Dialog | **Double-bordered** white box + **stippled drop shadow**, concise question, pill buttons | default double-ring pill | `.ol-notice` (`<dialog>`), `__inner`, `__msg` |
| Key-Value / Price List / Address | Property-sheet aligned rows (`dt` bold right-aligned), price rows with pill price tags, monospace address block | — | `.ol-kv`, `.ol-pricelist`, `.ol-address`, `.ol-footer` |

### Markup cheatsheet (public API)

| Class | Minimal markup |
|---|---|
| `.ol` | `<body class="ol">` (optional `data-theme="3d"` on `<html>`) |
| `.ol-window` | `<section class="ol-window"><header class="ol-window__hdr"><button class="ol-window__wmenu" aria-label="Window menu">▾</button><h1 class="ol-window__title">Portfolio</h1></header><div class="ol-window__controls">…</div><div class="ol-window__body">…</div></section>` |
| `.ol-popup`, `.ol-pin` | `<aside class="ol-popup"><header class="ol-popup__hdr"><button class="ol-pin" aria-pressed="true" aria-label="Pin window"></button><h2 class="ol-popup__title">Studio: Properties</h2></header><div class="ol-popup__body">…</div></aside>` |
| `.ol-btn`, `--default`, `--menu` | `<button class="ol-btn ol-btn--default">Apply</button>` / `<button class="ol-btn ol-btn--menu">File <span aria-hidden="true">▾</span></button>` |
| `.ol-abbrev` | `<span class="ol-abbrev"><button class="ol-abbrev__btn" aria-label="Choose format">▾</button><span class="ol-abbrev__val">Editorial</span></span>` |
| `.ol-exclusive` | `<div class="ol-exclusive" role="group"><button class="ol-exclusive__opt" aria-pressed="true">Print</button><button class="ol-exclusive__opt" aria-pressed="false">Web</button></div>` |
| `.ol-nonexclusive` | `<div class="ol-nonexclusive"><label class="ol-nonexclusive__opt"><input type="checkbox" checked><span>CMYK</span></label></div>` |
| `.ol-scrollpane`, `.ol-scrollbar` | `<div class="ol-scrollpane"><ul class="ol-list">…</ul><div class="ol-scrollbar" aria-hidden="true"><span class="ol-scrollbar__anchor"></span><span class="ol-scrollbar__cable"><span class="ol-scrollbar__elevator"><span>▲</span><span></span><span>▼</span></span></span><span class="ol-scrollbar__anchor"></span></div></div>` |
| `.ol-menu` | `<dialog class="ol-menu"><header class="ol-menu__hdr"><button class="ol-pin" aria-pressed="false"></button><strong>Workspace</strong></header><ul><li><button class="ol-menu__item is-default">Programs <span>▷</span></button></li></ul></dialog>` |
| `.ol-menu__list`, `__sep`, `__key` | `<ul class="ol-menu__list"><li><button class="ol-menu__item">Open… <span class="ol-menu__key">Meta+O</span></button></li><li class="ol-menu__sep" role="separator"></li><li><button class="ol-menu__item" disabled>Save</button></li></ul>` (inactive items dim; a `▷` span marks a submenu) |
| `.ol-menu--static`, `.ol-notice--static` | `<dialog class="ol-menu ol-menu--static" open>…</dialog>` (menu or notice drawn in place with its halftone shadow, for docs) |
| `.ol-btn.is-pressed`, `:disabled` | `<button class="ol-btn is-pressed">Find</button>` / `<button class="ol-btn" disabled>Undo</button>` (static pressed invert; inactive = dimmed ink) |
| `.ol-option`, `.ol-check` | `<label class="ol-option"><input class="ol-check" type="checkbox" checked> Wrap lines</label>` (a disabled input dims its label) |
| `.ol-field-row`, `.ol-label`, `.ol-field`, `.ol-error`, `.ol-req`, `.ol-req-legend` | `<p class="ol-req-legend"><span class="ol-req">*</span> Required</p><div class="ol-field-row"><label class="ol-label" for="n">Name:<span class="ol-req">*</span></label><div><input class="ol-field" id="n" required aria-invalid="true" aria-describedby="n-e"><p class="ol-error" id="n-e">Enter a name.</p></div></div>` (labels right-aligned beside the field from 520px) |
| `.ol-abbrev__select` | `<div class="ol-abbrev"><select class="ol-abbrev__select">…</select></div>` (abbreviated menu button drawn as a native select) |
| `.ol-pane`, `.ol-list`, `__hdr`, `__item` | `<div class="ol-pane"><div class="ol-list__hdr">◆ Studio</div><ul class="ol-list"><li><button class="ol-list__item" aria-selected="true">Spot</button></li></ul></div>` |
| `.ol-window__corners` | `<span class="ol-window__corners" aria-hidden="true"></span>` as first child of `.ol-window` (bottom L-corners) |
| `.ol-halftone-shadow` | `<aside class="ol-popup ol-halftone-shadow">…</aside>` (stippled drop shadow; the parent needs its own stacking context) |
| `.ol-slider` | `<input class="ol-slider" type="range" value="40" style="--ol-value:40%">` (channel fills black up to the drag box) |
| `.ol-gauge` | `<div class="ol-gauge"><div class="ol-gauge__bar"><div class="ol-gauge__fill" style="width:60%"></div></div><div class="ol-gauge__ends"><span>0</span><span>100</span></div></div>` (read-only) |
| `.ol-icons`, `.ol-icon` | `<div class="ol-icons"><button class="ol-icon" aria-selected="true"><svg class="ol-icon__glyph">…</svg><span class="ol-icon__label">Mail</span></button></div>` (closed-window icon: label inside the frame) |
| `.ol-kv`, `.ol-pricelist`, `.ol-address`, `.ol-footer` | `<dl class="ol-kv"><div><dt>Hours:</dt><dd>09–17</dd></div></dl>` / `<ul class="ol-pricelist"><li><div class="ol-pricelist__head"><h3 class="ol-pricelist__name">Diagram</h3><span class="ol-pricelist__price">€900</span></div><p class="ol-pricelist__desc">…</p></li></ul>` / `<address class="ol-address">…</address>` / `<footer class="ol-footer">…</footer>` |
| `.ol-notice` | `<dialog class="ol-notice"><div class="ol-notice__inner"><p class="ol-notice__msg">Discard unsaved edits?</p><form method="dialog" class="ol-buttons"><button class="ol-btn ol-btn--default" value="save">Save</button><button class="ol-btn" value="discard">Discard</button></form></div></dialog>` |

## Voice & copy

- **Window titles:** Concise noun or `Application: Function` format (`Text: Font Properties`, `Jane Doe: Selected Work`) (Plate 1, 5).
- **Buttons:** Clear verbs in Title Case (`Apply`, `Reset`, `Save`, `Discard`, `Properties…`). Use an ellipsis `…` ONLY when the command opens a pop-up window requiring additional input (Plates 2, 3).
- **Notices:** State the consequence plainly in one sentence, then ask a direct question (`You have unsaved edits. Do you want to save them before clearing the form?`) (Plate 5).

## Interaction principles

- **Simplicity & direct manipulation:** Keep base windows uncluttered; move infrequent properties into pinnable Property Windows.
- **Pushpin permanence:** Unpinned pop-up windows and menus dismiss after one command; pushing the pin in keeps the window open for repeated adjustments.
- **Default visibility:** Always show which button or menu item is the default using the unmistakable double-ring pill outline.
- **Coexistence & consistency:** Every window shares the same corner handles, control bar, and cable scrollbar geometry.

## Adapting to a modern website

- **Responsive:** Two-column Base Window + Property Window layouts stack cleanly below `820px`. Keep pill buttons ≥ `32px` tall (40px on touch) and form inputs ≥ `16px` to prevent mobile zoom.
- **Accessibility:** Pure `#000000` on `#FFFFFF` gives 21:1 contrast; all custom setting tiles and pushpins use native `<button aria-pressed>` or `<input>` elements with clear focus outlines.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using square Windows 95 or Mac OS 8 bevel buttons | OPEN LOOK buttons are unmistakable **rounded pills (`border-radius: 999px`)** |
| Using blurred CSS `box-shadow` on menus and notices | Use crisp **halftone stippled checkerboard shadows** |
| Omitting the double ring on default buttons | Default pill buttons (`Apply`, `Save`) always display the inner double-ring outline |
| Forgetting the L-shaped corner handles and pushpins | Base windows carry L-notched corners; pop-ups and menus carry the horizontal Pushpin |
| Drawing a modern flat scrollbar | Include the iconic **cable-and-elevator** scrollbar (anchors + proportional cable + 3-part elevator) |

## Legal

Paraphrase the guidelines; do not paste text or reuse Sun/AT&T artwork or logos. IBM Plex Sans and IBM Plex Mono are licensed under the SIL Open Font License. Describe results as "inspired by the OPEN LOOK GUI (1989–1990)" and never imply affiliation with Sun Microsystems, Oracle, or AT&T.
