---
name: ui-style-nextstep
description: Use when styling, theming or branding a website/app to look like NeXTSTEP 3.0 (NeXT, 1992–1993) — e.g. "NeXTSTEP style", "NeXT cube UI", "4-shade monochrome grayscale", "floating vertical menu", "left-side scrollbar", "NeXT column browser", "beveled Dock tiles".
---

# NeXTSTEP 3.0 (NeXT, 1992–1993)

## Overview

NeXTSTEP 3.0 is the sculptural, architectural Unix workstation GUI built by NeXT Computer for its 2-bit MegaPixel Display. It is immediately recognizable by its **4-shade grayscale palette (`#000000`, `#555555`, `#aaaaaa`, `#ffffff`)**, **solid-black key-window title bars**, **floating vertical top-left menu** with attached right-opening submenus (no horizontal top menu bar), **left-side scrollers with dimpled knobs and bottom-paired arrows**, **2px chiseled bevel controls with the bent Return glyph on default buttons**, **multi-column Miller browser**, and **right-edge square Application Dock tiles**.
Source: [NeXTSTEP User Interface Guidelines (1993)](https://aresluna.org/ui-style-guides/NeXT/NeXTSTEP%20User%20Interface%20Guidelines%20(1993).pdf) and [NeXTSTEP 3.0 User Interface Guidelines (1992)](https://aresluna.org/ui-style-guides/NeXT/NeXTSTEP%203.0%20User%20Interface%20Guidelines%20(1992).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/nextstep/`). `tokens.css` loads **Arimo** and **IBM Plex Mono** from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Add `class="next"` to `<body>`. Default `color-scheme: light` renders the classic 4-shade MegaPixel monochrome workspace (`#555555` backdrop, `#aaaaaa` chrome, `#ffffff` document panes). Add optional `data-theme="color"` on `<html>` for the 1993 color-workstation cool-slate tint.
4. **Read `example.html` before building.** It demonstrates the complete three-column NeXTSTEP workspace (floating vertical Main Menu + attached submenus, key Standard Window with left-side scroller and Column Browser, ordinary Panel with key-window focus transfer, right-edge Dock tiles + Miniwindow, and an empty-titlebar Attention Panel).

Files: `tokens.css` (`--next-*`), `components.css`, `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--next-workspace` | `#555555` | 33% dark-gray workspace backdrop (observed, p. 3) |
| `--next-chrome` | `#aaaaaa` | 67% light-gray chrome, buttons, menus, Dock tiles (observed, pp. 4–8) |
| `--next-pane` / `--next-white` | `#ffffff` | Document panes, text fields, pressed/selected highlights (observed) |
| `--next-title-key-bg` | `#000000` | Solid black title bar with `#ffffff` bold text for key window (stated, p. 35) |
| `--next-title-main-bg` | `#555555` | Dark-gray title bar with `#ffffff` text when main window is not key (stated, p. 35) |
| `--next-title-idle-bg` | `#aaaaaa` | Light-gray title bar with `#000000` text for inactive windows/panels (observed, p. 35) |
| `--next-radius` | `0px` | Sharp architectural corners everywhere (except circular radio wells & knob dimples) |
| `--next-font` / `--next-mono` | `Arimo` / `IBM Plex Mono` | Freely licensed web substitutes for Helvetica / Ohlfs & Courier |
| `--next-tile-size` | `64px` | Square beveled Application Dock tiles and Miniwindows (observed, pp. 5–6) |
| `--next-scroller-w` | `19px` | Left-side vertical scroller with dithered well and bottom-paired arrows (observed, p. 82) |

## Typography

- **Original:** Display PostScript **Helvetica** (Regular, Bold, Oblique) for all window titles, menus, buttons, switches, browsers, and body copy; **Ohlfs** and **Courier** for monospaced technical text, code, and tabular readouts.
- **Web substitute:** **Arimo** (400/600/700, Apache-2.0 — metric-compatible Helvetica/Arial family) paired with **IBM Plex Mono** (400/600, OFL) for numerical metrics, license IDs, prices, and contact links. Never bundle proprietary Helvetica or Ohlfs files.
- **Roles:**
  - Title bar & menu title: `13px` bold (`700`), centered in windows/panels, left-aligned in vertical menus.
  - Menu items, buttons, form labels, browser rows: `13px` regular (`400`) or bold (`700`) for form/group labels.
  - Body copy, text fields, price figures: `14px` regular (`line-height: 1.42`).
  - Attention panel title: `18px` bold (`700`) beside the `48×48px` icon.
  - Hero `<h1>`: `clamp(20px, 2.6vw, 26px)` bold (`700`).
  - Micro labels (Dock tile labels, table/browser headers, validation errors): `12px` (`9px` inside `64px` Dock tiles).

## Colour

NeXTSTEP's signature restraint comes from its exact 2-bit MegaPixel 4-shade ramp (`0x00`, `0x55`, `0xAA`, `0xFF`):

| Role | Token | Value | Contrast / Usage |
|---|---|---|---|
| Pure black | `--next-black` | `#000000` | Key title bar, menu title bars, `1px` frames, primary ink (`21:1` on white, `8.96:1` on `#aaaaaa`) |
| Dark gray | `--next-dark` | `#555555` | Workspace backdrop, main-not-key title bar (`7.46:1` with white), browser headers, bevel shadows, disabled text |
| Light gray | `--next-light` | `#aaaaaa` | Window chrome, button faces, menu cells, scroller knobs, Dock tiles, inactive title bar (`8.96:1` with black) |
| Pure white | `--next-white` | `#ffffff` | Document panes, text fields, **active/pressed highlight** on buttons/menus/selected rows, top-left bevel highlights |
| Error ink (web adaptation) | `--next-error-ink` | `#7a0000` | High-contrast dark crimson on white error callout (`10.1:1`) for accessible inline form validation |

**How 3D bevels work:** Every raised surface sits inside a crisp `1px solid #000000` border with a **light source at top-left** — `1px #ffffff` highlight along top/left edges (reinforced by `#cccccc` inner step on buttons) and `1px #555555` shadow along bottom/right edges. Pressing a button or selecting a menu/list item **flashes the face solid `#ffffff`** and inverts the bevel (`#000000` top-left, `#ffffff` bottom-right). Recessed fields and grooved boxes invert the bevel (`#555555` outer top-left, `#ffffff` outer bottom-right).

## Layout & spacing

- **Three-zone workspace:** Floating vertical Main Menu (`148px` wide) at top-left, central window/panel stage (`minmax(0, 1fr)`), and right-edge Application Dock (`64px` wide) with `14px` gutters (`max-width: 1120px`).
- **Window anatomy:** `24px` title bar (`16×16px` miniaturize button on left, centered bold title, `16×16px` close button on right), `14px` interior padding, and an `8px` three-segment notched resize bar along the bottom of standard windows (omitted on ordinary and attention panels).
- **Control spacing:** `8px` horizontal gap between action buttons (right-aligned along the lower edge); `12px` vertical rhythm between form rows; `16px` (`--next-space-group`) mandatory gap below grooved option groups before the next control.
- **Title-bar vs `<h1>` semantics (unambiguous rule):** Window title bars are chrome identifying the document or workspace context (`<span class="next-window__title">` on standard windows; `<h2>` on secondary panels). The page's single `<h1>` always lives inside `.next-hero` (`<h1 class="next-hero__title">`), never duplicated in chrome.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Workspace Shell | Dark-gray backdrop, left floating menu, center stage, right Dock | Responsive single column `<860px` | `.next`, `.next-workspace`, `.next-stage` |
| Vertical Menu & Submenu | Black title bar + stacked beveled gray command cells; right edge holds `▸` OR single-char shortcut only | Hover/active/attached = `#ffffff` fill; disabled = `#555555` ink | `.next-menu`, `__title`, `__close`, `__list`, `__item`, `.is-active`, `--submenu`, `__arrow`, `__key` |
| Mobile Navigation | Compact black bar with brand + beveled `Menu ▾` drawer trigger `<860px` | `aria-expanded="true"` pressed white | `.next-mobile-bar`, `__brand`, `__toggle` |
| Standard Window & Panel | `1px #000` frame, `24px` title bar, `16×16` mini/close buttons, `8px` notched resize bar | Key = `#000` bar; Main = `#555` bar; Inactive = `#aaa` bar | `.next-window`, `--main`, `--inactive`, `__bar`, `__btn`, `--mini`, `--close`, `__title`, `__body`, `--chrome`, `__resize` |
| Left-Side Scroller | `19px` left rail, 2-bit dithered well, beveled knob with center dimple, paired `▲ ▼` buttons at bottom | Active arrow = `#ffffff`; native `.next-scrollbox` styled | `.next-scrollpane`, `.next-scroller`, `__bar`, `__knob`, `__arrows`, `__btn`, `.next-scrollbox` |
| Button & Default Button | Sharp `0px` corners, 2px chiseled bevel; default adds bent Return SVG glyph on right | Hover `#bcbcbc`; active/pressed = solid `#ffffff`; Return glyph hides when window isn't key | `.next-btn`, `--default`, `__return`, `.next-buttons` (right-aligned default; `--start` for left) |
| Text Field & Date/Time | Recessed `#ffffff` well inside `#000` frame; covers text, email, textarea, `date`, `time`, `datetime-local` | Focus ring; `aria-invalid="true"` crimson frame + `.next-error` | `.next-field-row`, `.next-label`, `.next-field`, `.next-req`, `.next-legend`, `.next-error` |
| Switch (Checkbox) | `15×15px` beveled gray square with crisp dark checkmark | Checked = recessed bevel + checkmark | `.next-switch`, `.next-option`, `.next-options` (`--inline`) |
| Radio Button | `15×15px` recessed circular well | Checked = bright `#ffffff` filled circle | `.next-radio`, `.next-option`, `.next-options` |
| Pop-up & Pull-down Lists | Beveled gray select; Pop-up uses stacked-square icon (sets state, wrapped in grooved box); Pull-down uses `▽` (starts action) | Native `<select>` focus/open | `.next-popup`, `.next-pulldown`, `.next-box`, `__title` |
| Slider | Recessed `#555` track + raised beveled thumb + monospace readout | Interactive range input | `.next-slider-wrap`, `.next-slider`, `__val` |
| Multiform Tabs | Abutting beveled tiles (NeXT graphical radio switcher) | `aria-selected="true"` = `#ffffff` recessed | `.next-tabs`, `.next-tab`, `.next-tabpanel` |
| Column Browser | Multi-column Miller view: `#555` white-text headers, left mini-scrollers, `#aaa` lists with `▸` branches, bottom horizontal scroller | Selected row = `#ffffff` fill | `.next-browser`, `__cols`, `__col`, `__hdr`, `__pane`, `__track`, `__list`, `__item`, `__branch`, `__preview`, `__hscroll` |
| Data Table | Crisp `1px` grid with `#555` beveled headers matching browser columns | Horizontal scroll wrapper | `.next-table-wrap`, `.next-table` |
| Attention Panel (`<dialog>`) | **Empty solid `#000` title bar**, `48×48` icon + `18px` bold title, etched groove divider, lower-right buttons | Default Return button at lower-right | `.next-alert`, `__bar`, `__head`, `__icon`, `__title`, `__body`, `__msg` |
| Dock Tiles & Miniwindow | `64×64px` beveled gray tiles stacked on right edge; non-running shows 3 lower-left dots `...` | `.is-running` hides dots; `.is-launching` flashes `#ffffff` | `.next-dock`, `.next-tile`, `.is-running`, `.is-launching`, `__icon`, `__label`, `__dots`, `.next-miniwindow` |

### Markup cheatsheet (public API)

Every prefixed class used in `example.html` (unprefixed classes in `example.html` are page-layout helpers only):

| Class | Minimal markup |
|---|---|
| `.next`, `.next-workspace`, `.next-stage` | `<body class="next"><div class="next-workspace"><nav class="next-menu-rail">…</nav><main class="next-stage">…</main><aside class="next-dock">…</aside></div></body>` |
| `.next-mobile-bar` | `<div class="next-mobile-bar"><span class="next-mobile-bar__brand">App</span><button class="next-mobile-bar__toggle" aria-expanded="false">Menu ▾</button></div>` |
| `.next-menu`, `--submenu` | `<div class="next-menu"><div class="next-menu__title"><span>App</span></div><ul class="next-menu__list"><li><button class="next-menu__item"><span>Info</span><span class="next-menu__arrow"></span></button><div class="next-menu next-menu--submenu" hidden>…</div></li></ul></div>` |
| `.next-window`, `--main`, `--inactive` | `<section class="next-window"><header class="next-window__bar"><button class="next-window__btn next-window__btn--mini">…</button><span class="next-window__title">Title</span><button class="next-window__btn next-window__btn--close">…</button></header><div class="next-window__body">…</div><div class="next-window__resize"><span></span><span></span><span></span></div></section>` |
| `.next-scrollpane`, `.next-scroller` | `<div class="next-scrollpane"><div class="next-scroller"><div class="next-scroller__bar"><div class="next-scroller__knob"></div></div><div class="next-scroller__arrows"><button class="next-scroller__btn">▲</button><button class="next-scroller__btn">▼</button></div></div><div class="next-scrollpane__content">…</div></div>` |
| `.next-btn`, `--default`, `.next-buttons` | `<div class="next-buttons"><button class="next-btn">Cancel</button><button class="next-btn next-btn--default"><span>Save</span><svg class="next-btn__return">…</svg></button></div>` *(right-aligned by default; add `.next-buttons--start` for left)* |
| `.next-browser` | `<div class="next-browser"><div class="next-browser__cols"><div class="next-browser__col"><div class="next-browser__hdr">Group</div><div class="next-browser__pane"><div class="next-browser__track"><span class="next-browser__track-knob"></span></div><ul class="next-browser__list"><li><button class="next-browser__item" aria-selected="true"><span>Item</span><span class="next-browser__branch"></span></button></li></ul></div></div></div><div class="next-browser__hscroll">…</div></div>` |
| `.next-tabs`, `.next-tab` | `<div class="next-tabs" role="tablist"><button class="next-tab" role="tab" aria-selected="true">Fees</button></div><div class="next-tabpanel" role="tabpanel">…</div>` |
| `.next-box`, `.next-options` | `<fieldset class="next-box"><legend class="next-box__title">Options</legend><div class="next-options"><label class="next-option"><input class="next-switch" type="checkbox"><span>Scale Model</span></label></div></fieldset>` *(enforces `16px` gap before next field)* |
| `.next-field-row`, `.next-error` | `<p class="next-legend">Fields marked <span class="next-req">*</span> are required.</p><div class="next-field-row"><label class="next-label" for="e">Email:<span class="next-req">*</span></label><div><input class="next-field" id="e" type="email" required aria-invalid="true" aria-describedby="e-err"><p class="next-error" id="e-err" role="alert">Enter a valid email.</p></div></div>` |
| `.next-popup`, `.next-pulldown`, `.next-slider` | `<select class="next-popup"><option>RT60</option></select>` / `<select class="next-pulldown"><option>Action</option></select>` / `<div class="next-slider-wrap"><input class="next-slider" type="range"><output class="next-slider__val">1.9 s</output></div>` |
| `.next-btn.is-pressed` | `<button class="next-btn is-pressed">Mark</button>` (white pressed highlight drawn statically, for docs) |
| disabled field / option | `<input class="next-field" disabled>` (gray, dimmed ink) · `<label class="next-option"><input class="next-switch" type="checkbox" disabled><span>…</span></label>` (dimmed label) |
| `.next-alert` | `<dialog class="next-alert"><div class="next-alert__bar"></div><div class="next-alert__head"><div class="next-alert__icon">…</div><h2 class="next-alert__title">Quit</h2></div><div class="next-alert__body"><p class="next-alert__msg">Save changes?</p><form method="dialog" class="next-buttons">…</form></div></dialog>` |
| `.next-dock`, `.next-tile`, `.next-miniwindow` | `<aside class="next-dock"><button class="next-tile is-running"><svg class="next-tile__icon">…</svg><span class="next-tile__label">App</span><span class="next-tile__dots"><span></span><span></span><span></span></span></button><button class="next-miniwindow"><span class="next-miniwindow__bar">Doc.rtf</span><span class="next-miniwindow__body">…</span></button></aside>` |
| `.next-hero`, `.next-kv` | `<div class="next-hero"><div><p class="next-hero__kicker">Kicker</p><h1 class="next-hero__title">Brand</h1><p class="next-hero__lead">Summary</p></div><aside class="next-hero__facts"><h2 class="next-hero__facts-title">Facts</h2><dl class="next-kv"><div><dt>Hours</dt><dd>08:30 – 18:00</dd></div></dl></aside></div>` |
| `.next-pricelist` | `<ul class="next-pricelist"><li class="next-pricelist__row"><div class="next-pricelist__head"><h3 class="next-pricelist__name">Audit</h3><span class="next-pricelist__price">$6,400</span></div><p class="next-pricelist__desc">Details…</p></li></ul>` *(price is always body size `14px`)* |
| `.next-table`, `.next-address`, `.next-footer` | `<div class="next-table-wrap"><table class="next-table">…</table></div>` · `<address class="next-address"><a class="next-address__link" href="tel:+16505550148">+1 (650) 555-0148</a></address>` · `<footer class="next-footer">…</footer>` |

### Content patterns

- **(a) Key–value rows (`.next-kv`):** Flex rows separated by `1px dotted #555555`, bold `<dt>` left, monospaced `<dd>` right.
- **(b) Price list (`.next-pricelist`):** Bordered white rows with bold title left, beveled gray price badge right at **full body size (`14px`)** — never shrunk to caption size — and secondary description below.
- **(c) Hero / site header (`.next-hero`):** Two-column grid placing the single page `<h1>` and intro beside a raised gray `.next-hero__facts` card; below `640px` it stacks vertically with facts immediately beneath the headline and before all subsequent sections.
- **(d) Address / contact block (`.next-address`):** Semantic `<address>` in a beveled gray box (inside a tab panel or window section) with `tel:` and `mailto:` links whose visible text is the complete, selectable number or email address.
- **(e) Required fields & validation (`.next-req`, `.next-legend`, `.next-error`):** Visible `*` marker plus native `required` attribute (`aria-required` only on custom ARIA widgets), a legend line above the form, and high-contrast white/crimson inline errors linked via `aria-describedby` with `aria-invalid="true"` on invalid inputs.
- **(f) Option groups (`.next-options` inside `.next-box`):** Enforces `--next-space-group` (`16px`) below every checkbox/radio group so controls never collide with the next field.
- **Footer (`.next-footer`):** Single flat beveled `#aaaaaa` status strip across the bottom of the workspace stage carrying studio contact info and attribution.

## Voice & copy

- **Capitalisation scope:** Menu commands, buttons, window/panel titles, and grooved box headings use **Title Case** (first, last, and major words capitalized, e.g. `Save As...`, `Revert to Saved`, `Room Typology`). Page hero headings may use Title Case; body copy, descriptions, and attention-panel messages use **sentence case**.
- **Three-period rule (`...`) scope:** Append **three ASCII periods (`...`)** — explicitly not the typographic ellipsis glyph (p. 60) — ONLY to menu commands or buttons that always open a non-warning panel (`Preferences...`, `Info Panel...`, `Print...`). Omit `...` on warning/destructive commands (`Quit`, `Revert`), on commands opening standard windows (`New`), and on ordinary in-page navigation links.
- **Action verbs & state toggles:** Label buttons and attention-panel choices with explicit verbs (`Replace`, `Review Brief`, `Send Request`) rather than `Yes`/`No` or generic `OK` (use `OK` only when it is the single button in an informational alert). Never put checkmarks in menus; instead flip the command verb (`Hide Panel` ↔ `Show Panel`).
- **Attention panel wording:** Name the alert after the triggering command (`Quit`, `Print`), explain the consequence plainly in one sentence, and always provide `Cancel` beside a lower-right default action button that carries out the safest non-contradictory path (never make `Cancel` the default).

## Interaction principles

- **User control & modelessness:** Keep work in ordinary windows and panels; reserve modal Attention Panels strictly for destructive confirmations or blocking errors.
- **Direct manipulation & instant feedback:** Buttons and menu cells must highlight solid `#ffffff` immediately on press; sliders and browsers update previews continuously without intermediate confirm clicks.
- **Key window vs. main window clarity:** Distinguish where typing goes (solid `#000000` title bar + visible Return glyph on the default button) from the supporting working document (`#555555` dark-gray title bar) and inactive windows (`#aaaaaa`).
- **Shallow, predictable menu hierarchy:** Keep commands within one or two levels of the top-left Main Menu, never duplicate a command name across menus, and disable invalid commands rather than failing silently.
- **Right control for the job:** Use switches for independent options, radio buttons for small one-of-many groups, pop-up lists when space is tight (always titled in a grooved box), pull-down lists for secondary actions, and browsers strictly for hierarchical data.
- **Reversible actions:** Always offer `Cancel` in interrupting alerts and `Revert` in inspector/form panels so users can explore safely.

## Adapting to a modern website

- **Web additions (bounded):** Original NeXTSTEP lacked pointer hover states on buttons/links and used a fixed `1120×832` screen. This stylesheet adds subtle hover brightening (`#bcbcbc` on buttons, `#ffffff` on menu items and bare links), crisp `2px solid #000000` `:focus-visible` outlines for keyboard users, and a responsive collapse below `860px` where the floating vertical menu becomes a collapsible drawer behind `.next-mobile-bar` and the right-edge Dock wraps into a horizontal tile strip.
- **Accessibility & touch:** All primary monochrome combinations (`#000` on `#fff` = `21:1`, `#000` on `#aaa` = `8.96:1`, `#fff` on `#555` = `7.46:1`) exceed WCAG AAA. Below `640px`, form fields scale to `16px` (preventing iOS auto-zoom) and buttons expand to `36px` tall. Respect `prefers-reduced-motion` by disabling scroller knob transitions.
- **Whole-site vs. accent:** Works best as a full-page architectural shell for technical studios, audio/engineering labs, developer tools, or portfolios where crisp monochrome hierarchy shines.

## Common mistakes

| Mistake | Fix |
|---|---|
| Adding a horizontal Mac/Windows menu bar across the top | NeXTSTEP uses a **floating vertical Main Menu** in the upper-left with right-attached submenus |
| Putting scrollbars on the right side of windows | Place the vertical scroller on the **left edge** with paired `▲ ▼` buttons grouped at the bottom and a dimpled knob |
| Using rounded corners or soft blurred shadows | Use sharp `0px` corners and crisp **2px chiseled light/dark bevels** (only radio wells and knob dimples are round) |
| Making pressed buttons dark or colored | NeXTSTEP highlights pressed buttons, active menu items, and selected browser rows in **solid `#ffffff` white** |
| Drawing an outlined ring around default buttons | Mark the default action button with the **bent Return arrow glyph** on the right — and hide it when its window is not key |
| Giving Attention Panels a text title bar or `Yes`/`No` buttons | Attention Panels have an **empty solid black title bar**, icon + large title inside, groove divider, and explicit verb buttons |
| Adding checkmarks inside vertical menus | Never show state in menus; change the verb (`Hide Panel` ↔ `Show Panel`) or place switches/radios inside a panel |

## Legal

All guidance is paraphrased in original wording from NeXTSTEP documentation; do not copy guide prose verbatim or reuse NeXT cube logos, NeXTSTEP artwork, or proprietary fonts (Helvetica, Ohlfs). Arimo (Apache-2.0) and IBM Plex Mono (SIL OFL) are freely licensed substitutes. Describe projects as "inspired by NeXTSTEP 3.0 (1992–1993)" and never imply affiliation with or endorsement by NeXT or Apple.
