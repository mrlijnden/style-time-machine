---
name: ui-style-sgi-indigo-magic
description: Use when styling, theming or branding a website/app to look like SGI Indigo Magic (Silicon Graphics IRIX 5.x / 4Dwm, 1994) — e.g. "SGI Indigo Magic", "IRIX 4Dwm desktop", "Silicon Graphics workstation UI", "Toolchest menu", "burnished aluminum Motif chrome", "red checkmark and blue diamond radio".
---

# SGI Indigo Magic (Silicon Graphics IRIX, 1994)

## Overview

SGI Indigo Magic is Silicon Graphics' iconic 1994 Unix workstation desktop for IRIX 5.x, pairing the **4Dwm** window manager with an enhanced IRIS IM (Motif) toolkit. It is immediately recognizable by its **burnished aluminum neutral chrome with crisp `1px` black widget outlines**, **mitered 4Dwm window frames** (muted terracotta-rose when active, cool slate when inactive), **bold-oblique Helvetica titles and menu bars with wedge-stroked mnemonics**, **floating Toolchest launcher**, **dusty-rose editable text fields**, **vivid red checkmarks and blue-triangle diamond radio buttons**, and **ridged metallic thumbwheels**.
Source: [Indigo Magic User Interface Guidelines (1994) on aresluna.org](https://aresluna.org/ui-style-guides/SGI/Indigo%20Magic%20User%20Interface%20Guidelines%20(1994).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/sgi-indigo-magic/`). `tokens.css` loads Arimo and IBM Plex Mono from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="sgi"` on `<body>`. `tokens.css` sets `color-scheme: light` and defaults to the classic **IndigoMagic** scheme (terracotta-rose active 4Dwm frame `#b78787`, rose-clay editable fields `#d2b2b2`). Optional scheme switches on `<html>`: `data-scheme="pacific"` (periwinkle-teal active frame) or `data-scheme="gotham"` (burnished slate).
4. **Read `example.html` before building.** It demonstrates the Toolchest launcher, minimized workstation tiles, active/inactive mitered 4Dwm windows, bold-oblique menu bar with stroked mnemonics, interactive thumbwheel viewport, sloped binder tabs, integrated scrollbars, rose vs. grey text fields, red checkmarks, blue diamond radios, and standard Indigo Magic warning dialogs.

Files: `tokens.css` (`--sgi-*`), `components.css` (`.sgi-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| Workspace backdrop | `#324f63` → `#47687d` indigo-teal gradient | observed |
| Burnished aluminum chrome | `#c2c5ca` (locate highlight `#d6d9de`) | stated (Ch. 3 p.38–39) / observed |
| Widget outline | `1px solid #000000` on standalone controls | stated (Ch. 3 p.38) |
| Active 4Dwm frame | `#b78787` terracotta-rose (inactive `#98a0aa`) | observed (Color Scheme Browser) |
| Editable / readonly fields | `#d2b2b2` rose-clay / `#a9aeb6` cool grey | stated (Ch. 9 p.192) / observed |
| Toggle indicators | Red check `#dc1414`; blue radio triangle `#274da6` | stated (Ch. 3 p.39–40) / observed |
| Fonts | Arimo (for Helvetica / Bold Oblique) + IBM Plex Mono | web substitute |
| 4Dwm frame / title height | `6px` resize frame (`22px` corner joints), `26px` title bar | observed |
| Option group gap | `14px` bottom margin (`--sgi-group-gap`) | adapted |

## Typography

- **Original:** Helvetica in Regular, Bold, and signature **Bold Oblique** for 4Dwm window titles, Toolchest entries, menu bars, pull-down menus, and option buttons (Ch. 3 p.41); fixed-width screen font for status bars, terminal views, and numeric fields.
- **Web substitute:** **Arimo** (400, 700, italic 400, italic 700 — Apache 2.0, metric-compatible with Helvetica) for all UI chrome, with `font-weight: 700; font-style: italic` matching SGI's unmistakable Bold Oblique chrome; **IBM Plex Mono** (400, 600 — OFL) for text inputs, telemetry, addresses, and prices. Never embed proprietary Helvetica binaries.
- **Roles:** 4Dwm window title `14px` bold italic; Toolchest & menu bar `13px` bold italic; body & prices `14px` regular; form labels `13px` bold; hero `<h1>` `clamp(20px, 2.8vw, 26px)` bold; status footer & helper metadata `12px` mono.

## Colour

Indigo Magic intentionally keeps UI chrome neutral ("burnished aluminum") so vivid colors remain reserved for 3D graphics and user content (Ch. 3 p.41). Depth uses smooth upper-left highlight bevels (`#eef0f3`) and lower-right shadows (`#6d7178` / `#484c52`) framed by crisp `1px solid #000000` widget outlines.

| Role | IndigoMagic (default) | Pacific (`data-scheme="pacific"`) | Gotham (`data-scheme="gotham"`) |
|---|---|---|---|
| Desktop backdrop | `#324f63` → `#47687d` | `#264857` → `#3c6978` | `#383b4a` → `#4b4f61` |
| Chrome / locate hover | `#c2c5ca` / `#d6d9de` | `#c2c5ca` / `#d6d9de` | `#c2c5ca` / `#d6d9de` |
| Active 4Dwm frame | `#b78787` (terracotta-rose) | `#7b9fb2` (periwinkle-teal) | `#99a3b4` (slate) |
| Inactive 4Dwm frame | `#98a0aa` | `#98a0aa` | `#98a0aa` |
| Editable text well | `#d2b2b2` (rose-clay) | `#c2d4de` (ice-slate) | `#cdd2da` (cool silver) |
| Read-only well / pane | `#a9aeb6` / `#d2d6dc` | `#a9aeb6` / `#d2d6dc` | `#a9aeb6` / `#d2d6dc` |
| Check / Radio / Select | `#dc1414` / `#274da6` / `#000000` | `#dc1414` / `#274da6` / `#000000` | `#dc1414` / `#274da6` / `#000000` |

## Layout & spacing

- **Desktop & Toolchest:** Max container width `1080px` over the indigo-teal workspace. Anchor the `148px` vertical **Toolchest** at upper-left beside the main primary window (`16px` gap), with compact `78px` minimized window tiles directly below or beside it.
- **4Dwm Window Frame:** `6px` beveled resize border with `22px` mitered corner handle cuts, `26px` title bar, `14px` interior body padding (`--sgi-pad`), and `10px` control gaps (`--sgi-gap`).
- **Form & Control Rhythm:** Right-aligned bold labels (`146px` column above `560px`, stacked below) with a colon and `10px` gap beside controls; indent checkbox and radio items `14px` beneath their group legend (Ch. 9 p.188) and leave a mandatory `14px` gap (`--sgi-group-gap`) before the next field.
- **Buttons:** Minimum `30px` height (`72px` min width); default buttons carry an extra `3px` recessed bevel moat around the button border.

## Components

**Title-bar vs. heading semantics rule:** 4Dwm title bars identify the window (`AppName : Context`) and use `<h2>` (or `<span class="sgi-window__title">` in dialogs). The page's single `<h1>` lives inside the main primary window's `.sgi-hero` workspace body so document headings reflect site hierarchy rather than window chrome.

| Component | Look | States | Class |
|---|---|---|---|
| Workspace & Toolchest | Deep teal-indigo desk; stacked beveled bold-oblique launcher with vertical roll glyph | hover brighten, pressed inset; wraps horizontally on mobile `≤ 780px` | `.sgi`, `.sgi-workspace`, `.sgi-toolchest`, `__hdr`, `__list`, `__item`, `__glyph` |
| Minimized Window Tile | `78px` aluminum badge with dark CRT preview well and bold label | hover locate highlight | `.sgi-min-tile`, `__screen`, `__label` |
| 4Dwm Window | `6px` mitered resize frame, `▬` menu button, bold-oblique title, `▪`/`□` buttons, optional status strip | active terracotta-rose / `--inactive` slate | `.sgi-window`, `--inactive`, `__inner`, `__hdr`, `__wbtn` (`--left`/`--right`), `__wbtns`, `__title`, `__body`, `__status`, `.sgi-glyph-menu`/`-min`/`-max` |
| Menu Bar & Menu | Full-width beveled bar, bold-oblique items with wedge-stroked mnemonics (`Help` right-aligned); `<dialog>` pull-down with accelerators | hover bevel, `aria-expanded`, `:disabled` | `.sgi-menubar`, `__item`, `__help`, `.sgi-mnemonic`, `.sgi-menu`, `__hdr`, `__list`, `__item`, `__accel`, `__sep` |
| Pushbutton | `1px` black outline, smooth metallic bevel, `2px` corners; default button sits in a recessed bevel moat | hover locate highlight, active inset, `:disabled` etched; row right-aligned by default (`--start` for left) | `.sgi-btn`, `--default`, `--compact`, `.sgi-buttons`, `--start` |
| Option Button (`<select>`) | Raised beveled button, bold-oblique current value + horizontal beveled bar decal `▭` on right | hover brighten, `:disabled` | `.sgi-select-wrap`, `.sgi-select` |
| Text Fields & Errors | Recessed `1px` black well; editable rose-clay (`#d2b2b2`), read-only cool grey (`#a9aeb6`); covers `date`/`time`/`datetime-local` | `:focus`, `[readonly]`/`--readonly`, `:disabled`, `[aria-invalid="true"]` red band | `.sgi-legend`, `.sgi-required`, `.sgi-field-row`, `.sgi-label`, `.sgi-field`, `--readonly`, `.sgi-error` |
| Checkbox & Radio | Rounded square well + **red check mark**; 45° rounded diamond + **blue right triangle**; indented inside option group | hover brighten, `:checked` concave, `:disabled` | `.sgi-option-group`, `__legend`, `__items` (`--inline`), `.sgi-option`, `.sgi-check`, `.sgi-radio` |
| Thumbwheel | Ridged cylindrical metallic drum + square home/reset button `▣` | drag/keyboard range, home press | `.sgi-thumbwheel`, `__drum`, `__input`, `__home` |
| Indigo Magic Scale | Recessed trough slider with 3-ridge metallic thumb; display-only progress bar with slanted right bevel | active drag, live numeric readout | `.sgi-scale-wrap`, `.sgi-slider`, `.sgi-scale-val`, `.sgi-progress`, `__bar` |
| Sloped Binder Tabs | Curved/sloped notebook tabs seated in a recessed well; active tab merges seamlessly with panel | hover brighten, `aria-selected="true"` | `.sgi-tabs`, `.sgi-tab`, `.sgi-tabpanel` |
| Scrollpane, List & Table | Integrated right scrollbar with flat arrow decals and 3-groove thumb; solid black selected list rows; crisp table | hover brighten, `aria-selected="true"` | `.sgi-scrollpane`, `__content`, `.sgi-scrollbar`, `__btn`, `__track`, `__thumb`, `.sgi-list`, `__item`, `.sgi-table` |
| Icon Catalog Grid | Deep teal-slate recessed canvas (`#5d7e89`) with isometric SVG tiles | hover tint, `aria-selected="true"` black badge | `.sgi-icon-grid`, `.sgi-icon-tile` |
| Modal Dialog / Alert | 4Dwm frame without Minimize/Maximize, message badge (`!`/`⊘`/`i`), framed message box, beveled response bar | `<dialog>` modal, default moat button | `.sgi-dialog`, `__inner`, `__body`, `__icon` (`--warn`/`--error`), `__msg`, `__actions` |

### Markup cheatsheet (public API)

Every `.sgi-*` class used in `example.html`:

| Class | Minimal markup |
|---|---|
| `.sgi`, `.sgi-skip`, `.sgi-workspace` | `<body class="sgi"><a class="sgi-skip" href="#main-win">Skip</a><main class="sgi-workspace">…</main></body>` |
| `.sgi-toolchest` | `<nav class="sgi-toolchest"><div class="sgi-toolchest__hdr">Toolchest</div><ul class="sgi-toolchest__list"><li><a class="sgi-toolchest__item" href="#s"><span>Rates</span><span class="sgi-toolchest__glyph"></span></a></li></ul></nav>` |
| `.sgi-min-tile` | `<a class="sgi-min-tile" href="#hw"><span class="sgi-min-tile__screen">…</span><span class="sgi-min-tile__label">RenderQ</span></a>` |
| `.sgi-window` | `<section class="sgi-window"><div class="sgi-window__inner"><header class="sgi-window__hdr"><button class="sgi-window__wbtn sgi-window__wbtn--left"><span class="sgi-glyph-menu"></span></button><h2 class="sgi-window__title">App : View</h2><div class="sgi-window__wbtns"><button class="sgi-window__wbtn sgi-window__wbtn--right"><span class="sgi-glyph-min"></span></button><button class="sgi-window__wbtn sgi-window__wbtn--right"><span class="sgi-glyph-max"></span></button></div></header><div class="sgi-window__body">…</div><div class="sgi-window__status"><span>Status</span></div></div></section>` (add `.sgi-window--inactive` for background windows) |
| `.sgi-menubar`, `.sgi-mnemonic` | `<div class="sgi-menubar" role="menubar"><button class="sgi-menubar__item"><span class="sgi-mnemonic">P</span>roject</button><button class="sgi-menubar__item sgi-menubar__help"><span class="sgi-mnemonic">H</span>elp</button></div>` |
| `.sgi-menu` | `<dialog class="sgi-menu"><div class="sgi-menu__hdr">Project</div><ul class="sgi-menu__list"><li><button class="sgi-menu__item"><span>New…</span><span class="sgi-menu__accel">Ctrl+N</span></button></li><li class="sgi-menu__sep"></li></ul></dialog>` |
| `.sgi-menu__cascade`, `.sgi-menu[open]` (static) | `<button class="sgi-menu__item"><span>Open Recent</span><span class="sgi-menu__cascade" aria-hidden="true"></span></button>` (submenu arrow); a `<dialog class="sgi-menu" open>` or `<dialog class="sgi-dialog" open>` opened without `showModal()` stays in flow for static docs/specimens |
| `.sgi-buttons`, `.sgi-btn` | `<div class="sgi-buttons"><button class="sgi-btn sgi-btn--default">Submit Job</button><button class="sgi-btn sgi-btn--compact">Reset…</button></div>` (right-aligned by default; add `.sgi-buttons--start` for left-aligned) |
| `.sgi-select-wrap`, `.sgi-select` | `<div class="sgi-select-wrap"><select class="sgi-select"><option>SGI IRIS RGB (.rgb)</option></select></div>` |
| `.sgi-field-row`, `.sgi-field`, `.sgi-error` | `<p class="sgi-legend"><span class="sgi-required">*</span> Required</p><div class="sgi-field-row"><label class="sgi-label" for="e">Email: <span class="sgi-required">*</span></label><div><input class="sgi-field" id="e" required aria-invalid="true" aria-describedby="e-err"><p class="sgi-error" id="e-err">Enter a valid email.</p></div></div>` (add `.sgi-field--readonly` + `readonly` for non-editable wells) |
| `.sgi-option-group`, `.sgi-check`, `.sgi-radio` | `<fieldset class="sgi-option-group"><legend class="sgi-option-group__legend">Deliverables:</legend><div class="sgi-option-group__items sgi-option-group__items--inline"><label class="sgi-option"><input class="sgi-check" type="checkbox" checked><span>Alpha</span></label><label class="sgi-option"><input class="sgi-radio" type="radio" name="p" checked><span>OpenGL</span></label></div></fieldset>` |
| `.sgi-thumbwheel` | `<div class="sgi-thumbwheel"><span class="sgi-thumbwheel__drum"><input class="sgi-thumbwheel__input" type="range"></span><button class="sgi-thumbwheel__home" type="button" aria-label="Reset"></button></div>` |
| `.sgi-scale-wrap`, `.sgi-progress` | `<div class="sgi-scale-wrap"><input class="sgi-slider" type="range"><span class="sgi-scale-val">8×</span></div>` / `<div class="sgi-progress"><div class="sgi-progress__bar" style="width:78%"></div></div>` |
| `.sgi-tabs`, `.sgi-tabpanel` | `<div class="sgi-tabs" role="tablist"><button class="sgi-tab" role="tab" aria-selected="true">Rates</button></div><div class="sgi-tabpanel" role="tabpanel">…</div>` |
| `.sgi-scrollpane`, `.sgi-list`, `.sgi-table` | `<div class="sgi-scrollpane"><div class="sgi-scrollpane__content"><ul class="sgi-list"><li><button class="sgi-list__item" aria-selected="true"><span>IndigoMagic</span></button></li></ul></div><div class="sgi-scrollbar" aria-hidden="true"><span class="sgi-scrollbar__btn">▲</span><span class="sgi-scrollbar__track"><span class="sgi-scrollbar__thumb"><i></i><i></i><i></i></span></span><span class="sgi-scrollbar__btn">▼</span></div></div>` |
| `.sgi-icon-grid`, `.sgi-icon-tile` | `<div class="sgi-icon-grid"><button class="sgi-icon-tile" aria-selected="true"><svg>…</svg><span>voxel.iv</span></button></div>` |
| `.sgi-dialog` | `<dialog class="sgi-dialog"><div class="sgi-dialog__inner"><header class="sgi-window__hdr">…</header><div class="sgi-dialog__body"><div class="sgi-dialog__icon sgi-dialog__icon--warn">!</div><p class="sgi-dialog__msg">Message</p></div><form method="dialog" class="sgi-buttons sgi-dialog__actions">…</form></div></dialog>` |

### Content patterns

- **(a) Key–value rows (`.sgi-kv`):** `<dl class="sgi-kv"><div><dt>Operator Desk:</dt><dd>Mon–Sat 07:00–21:00</dd></div></dl>`
- **(b) Price list (`.sgi-pricelist`):** `<ul class="sgi-pricelist"><li><div class="sgi-pricelist__head"><h3 class="sgi-pricelist__name">Raytrace Pass</h3><span class="sgi-pricelist__price">$480 / hr</span></div><p class="sgi-pricelist__desc">Description…</p></li></ul>` — prices render at full body size (`14px`), never caption size.
- **(c) Hero / site header (`.sgi-hero`):** `<div class="sgi-hero"><div class="sgi-hero__main"><h1 class="sgi-hero__title">…</h1><p class="sgi-hero__lead">…</p></div><aside class="sgi-hero__facts">…</aside></div>` — side facts sit beside the headline on desktop and stack immediately beneath it before lower tabs/sections on mobile.
- **(d) Address / contact block (`.sgi-address`):** `<address class="sgi-address">…<a href="tel:+16505550194">+1 (650) 555-0194</a>…<a href="mailto:renders@voxelfoundry.example">renders@voxelfoundry.example</a></address>` inside a support window or contact panel, keeping full numbers and emails visible and selectable.
- **(e) Required fields & validation:** Place `.sgi-legend` above the form, append `<span class="sgi-required">*</span>` + native `required` on required inputs (`aria-required` only for custom non-input widgets), and attach `.sgi-error` via `aria-describedby` alongside `aria-invalid="true"`.
- **(f) Option groups (`.sgi-option-group`):** Wrap checkboxes/radios in `<fieldset class="sgi-option-group">` with a colon-terminated `<legend>` and indented `.sgi-option-group__items`; CSS enforces `14px` (`--sgi-group-gap`) clearance before the next field.
- **Footer (`.sgi-footer`):** Renders as an IRIX status-bar strip along the bottom edge of the workspace (`<footer class="sgi-footer"><span>…</span><span>…</span></footer>`).

## Voice & copy

- **Window title bars:** Format as `AppName : Document` or `AppName : Function` with spaces around the colon (`Voxel Foundry : Render Bureau`, `Voxel Foundry : Warning`); omit version numbers from title bars and place them in Product Information under Help (Ch. 3 p.48–49).
- **Capitalisation scope:** Use Title Case (book-title rules: capitalize first word and non-articles) for menu bar titles (single word only, Ch. 8 p.168), pull-down entries, pushbuttons, and option labels; use Sentence case for page body copy, descriptions, inline errors, and alert messages.
- **Ellipsis rule scope:** Append `…` ONLY to menu commands or pushbuttons that open a dialog requiring further user input (`Reset…`, `Book Render Slot…`, `New Render Job…`) (Ch. 8 p.158). Never put ellipses on direct in-page anchor jumps, tabs, or immediate actions.
- **Dialog actions:** Replace generic `Yes`/`No` or ambiguous `OK` in warnings with explicit action verbs (`Save` / `Discard` / `Cancel`, `Reset` / `Cancel`) in standard Motif/Indigo Magic order: primary actions left, `Cancel` and `Help` right (Ch. 10 p.213–215).
- **Error messages:** Name the specific entity (host, file, field) and state a concrete recovery step (Ch. 10 p.217).

## Interaction principles

- **Locate highlight:** Brighten interactive controls as the pointer passes over them so live widgets are immediately distinguishable from passive chrome or disabled items (Ch. 3 p.39).
- **Neutral chrome, vivid content:** Reserve saturated hues for user data, 3D viewports, and semantic indicators (red checkmark, blue radio triangle, error tint) rather than decorating window backgrounds (Ch. 3 p.41).
- **Editable vs. read-only clarity:** Distinguish editable text wells from read-only values by background fill (`#d2b2b2` rose-clay vs. `#a9aeb6` grey) rather than removing borders (Ch. 9 p.192).
- **Disable, never vanish:** Keep unavailable menu items, checkboxes, and option entries visible in a disabled state so spatial memory stays intact (Ch. 8 p.174, Ch. 9 p.187–188).
- **Direct, continuous manipulation:** Update viewports and numeric readouts live as the user drags a thumbwheel or Indigo Magic scale; offer a home button whenever a thumbwheel has a meaningful default (Ch. 9 p.198, p.201).
- **Consistent response order & Escape safety:** Order dialog pushbuttons consistently (`Action`, `Reset`, `Cancel`, `Help`), mark the safest default with a recessed moat, and map `Esc` to cancel dialogs (Ch. 10 p.213–214).

## Adapting to a modern website

- **Responsive behaviour:** Above `780px`, the Toolchest docks beside the main 4Dwm window; at `≤ 780px`, `.sgi-toolchest` automatically converts into a wrapped horizontal command bar with `36px` tap targets. Multi-column window grids and hero panels collapse to single-column stacks while keeping `.sgi-hero__facts` directly beneath the headline.
- **Accessibility:** All primary surfaces exceed WCAG AA contrast (`#000` on `#c2c5ca` is 11.9:1; `#000` on `#d2b2b2` editable fields is 10.6:1; `#000` on `#b78787` active title bars is 6.3:1). Native `<button>`, `<select>`, `<input>`, `<fieldset>`, and `<dialog>` elements provide keyboard and screen-reader semantics, with `2px` focus outlines and `prefers-reduced-motion` support.
- **Scope:** Apply full desktop chrome (Toolchest + 4Dwm windows) for technical studios, portfolios, or interactive tools; use individual `.sgi-window` cards or `.sgi-thumbwheel`/`.sgi-scale` widgets as accents on content-heavy pages.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using plain upright sans-serif for window titles and menus | SGI 4Dwm titles, Toolchest rows, menus, and option buttons use **Bold Oblique** (`font-weight: 700; font-style: italic`) |
| Putting a modern chevron `▾` on `<select>` option buttons | SGI option buttons display a **horizontal beveled bar decal (`▭`)** on the right (Ch. 9 Fig 9-2) |
| Rendering standard blue browser checkboxes and round radios | Indigo Magic uses **rounded square wells with a red check mark** and **45° diamonds with a blue triangle** (Fig 3-1A) |
| Making editable text fields stark `#ffffff` white | In the IndigoMagic scheme, editable text wells carry a **dusty rose-clay tint** (`#d2b2b2`), contrasting with cool grey read-only wells |
| Dropping the `1px` black widget outlines or mitered 4Dwm corners | Standalone buttons, scrollbars, and fields need `1px solid #000` outlines (Ch. 3 p.38), and 4Dwm frames need visible corner resize joints |
| Adding Minimize/Maximize buttons to modal dialogs | Per Table 3-1 (Ch. 3 p.47), dialogs omit Minimize buttons and menu bars |

## Legal

Paraphrase the guidelines in your own words; do not copy Silicon Graphics prose, vendor logos, trademarked IRIX icons, or proprietary Helvetica/IRIS font files. Arimo (Apache 2.0) and IBM Plex Mono (SIL OFL) are freely licensed web substitutes. Present work as "inspired by SGI Indigo Magic (1994)" and never imply affiliation with or endorsement by Silicon Graphics, Inc. or Hewlett Packard Enterprise.
