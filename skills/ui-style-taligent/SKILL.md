---
name: ui-style-taligent
description: Use when styling, theming or branding a website/app to look like Taligent CommonPoint (Apple / IBM / HP, 1995) — e.g. "Taligent CommonPoint style", "People Places and Things desktop", "compound document embedded frames", "floating tear-off menu palette", "1995 Apple IBM object-oriented GUI".
---

# Taligent CommonPoint (Apple / IBM / HP, 1995)

## Overview

Taligent CommonPoint is the 1995 object-oriented, document-centric desktop designed by the Apple–IBM–HP joint venture around the **People, Places, and Things** metaphor. Its crisp, architectural look is immediately recognizable by **sharp-cornered neutral grey (`#DDDDDD`) title tabs with proxy icons and minimizer/zoom boxes**, **embedded compound-document frames outlined with a 4pt border and solid black square corner handles**, **bright yellow (`#FFFF00`) active selection highlights**, **floating vertical tear-off menu and tool palettes**, **grouped opposing scrollbar arrows**, and **default command buttons framed in heavy deep navy (`#000066`)**.
Source: [Taligent CommonPoint Human Interface Guidelines (1995) on aresluna.org](https://aresluna.org/ui-style-guides/Taligent%20CommonPoint/Human%20Interface%20Guidelines%20(1995)/Docs/books/HI/HI_1.html).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g., `css/taligent/`) so they do not collide with other style skills. `tokens.css` loads **IBM Plex Sans** and **IBM Plex Mono** from Google Fonts.
2. Load `tokens.css` first, then `components.css`.
3. Add `class="tal"` on `<body>`. Default theme is the sampled 1995 neutral grey chrome (`color-scheme: light`); add `data-theme="stone"` on `<html>` for the warm Cupertino stone variant.
4. **Read `example.html` before building.** It demonstrates a complete People/Places/Things workspace, a compound document window with clickable embedded frames, Notebook/Place tabs, a Stationery & Folder container, floating Menu and Tool palettes, a People business card, and validated commission form controls.

Files: `tokens.css` (`--tal-*`), `components.css` (`.tal-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Basis |
|---|---|---|
| `--tal-desktop` | `#c8c8c4` (stone backdrop) | adapted from plates |
| `--tal-surface` | `#dddddd` (title tabs, buttons, panels) | observed (`1.png`, `HI106CTR`) |
| `--tal-surface-light` | `#efefef` (menus, dialogs, border areas) | observed (`4.png`) |
| `--tal-surface-doc` | `#ffffff` (document canvas, text fields) | observed (`1.png`–`3.png`) |
| `--tal-surface-recess` | `#bbbbbb` (scroll channel, active frame track) | observed (`2.png`, `3.png`) |
| `--tal-dragbar` | `#ababab` (menu palette drag bar) | observed (`4.png`) |
| `--tal-select-bg` | `#ffff00` (active text, list & field highlight) | observed (`3.png`, `HI106CTR_67`) |
| `--tal-default-outer` | `#000066` / `#003299` (default button ring) | observed (`HI106CTR_12`) |
| `--tal-size-ui` / `--tal-lh-ui` | `14px` / `1.36` (`19px`), `0.02em` tracking | stated (`HI_55`) |
| `--tal-radius` | `0px` (sharp architectural corners) | observed (`1.png`–`4.png`) |

## Typography

- **Original:** `TaligentSans Regular 14 point` with `19 points` line spacing and `0.02` tracking for all controls and default UI (`HI_55`); `TaligentSans 14 point Bold` for window title tabs (`HI_42`); `Taligent Sans 12 point` centered beneath Workspace icons (`HI_31`).
- **Web substitute:** **IBM Plex Sans** (400 / 500 / 600 / 700, SIL OFL) closely echoes TaligentSans's clean neo-grotesque proportions and open counters; **IBM Plex Mono** (400 / 500 / 600, SIL OFL) serves keyboard shortcuts, tabular prices, and linked data indicators. Never embed proprietary system fonts.
- **Roles:** Document hero `<h1>` `22px` bold; section / embedded frame `<h2>` `16px` bold; title tabs, buttons, labels, and body copy `14px` (`1.36` UI / `1.48` prose); Workspace icon labels and metadata `12px`.

## Colour

| Role | Neutral Grey (default) | Warm Stone (`data-theme="stone"`) |
|---|---|---|
| Workspace backdrop | `#c8c8c4` (subtle 4px dot grain) | `#c4bfb4` |
| Primary chrome (tabs, buttons) | `#dddddd` | `#dedad0` |
| Menu & dialog interior | `#efefef` | `#f1eee7` |
| Document canvas & inputs | `#ffffff` | `#ffffff` |
| Scroll channel / frame track | `#bbbbbb` | `#b8b3a8` |
| Menu tear-off drag bar | `#ababab` | `#a9a499` |
| Primary ink / outer border | `#000000` | `#000000` |
| Disabled ink | `#767676` (AA web; `#898989` raw) | `#767676` |
| Active selection highlight | `#ffff00` with `#000000` ink | `#ffff00` with `#000000` ink |
| Default button outer ring | `#000066` + `#003299` highlight | `#000066` + `#003299` highlight |

**Bevel construction:** Taligent uses crisp, shallow 1px architectural bevels inside a 1px `#000000` frame — never soft gradients or blurred glows. Raised chrome pairs `inset 1px 1px 0 #ffffff` (top/left) with `inset -1px -1px 0 #545454` (bottom/right). Pressed/sunken surfaces invert those two edges and darken the face to `#bbbbbb`.

## Layout & spacing

- **Window groups:** Primary document window (`minmax(0, 1fr)`) pairs with a floating left rail (`224px`) holding the Main Menu Palette, vertical Tool Palette (`48px`), and People/Inspector Panel (`16px` grid gap).
- **Spacing scale:** `4px` micro gaps, `8px` control-to-control spacing, `12px` field vertical rhythm, `16px` document body padding and enforced post-option-group gap (`--tal-option-gap`), `24px` workspace bottom margin.
- **Window chrome:** `28px` title tab, `17px` scrollbar channel with adjacent opposing arrows separated by a `2px` pause gap, `11px` bottom drag bar, and `4px` active embedded frame border with `6×6px` solid black corner handles.
- **Icons:** Flat 2D document/folder icons max `30×30pt` (`~32px`); 3D appliances and Places max `40×40pt` (`~36–40px`) (`HI_31`).

## Components

| Component | Look | States | Classes |
|---|---|---|---|
| Place Bar | Raised `#dddddd` strip with Place badge, live People chips, quick toggles | active pressed toggles | `.tal-place-bar`, `.tal-person-chip` |
| Document Window | 1px `#000` box, `#dddddd` title tab (`[×]`, proxy icon, bold title, `[—]` minimizer, `[┘]` zoom), 4 corner resize pips, bottom drag bar | active, `--inactive` (controls hidden), `--minimized` (collapses to title tab) | `.tal-window`, `__tab`, `__ctrl`, `__proxy`, `__title`, `__info`, `__body`, `__dragbar` |
| Proportional Scrollbar | `#bbbbbb` channel, raised thumb with centered grip bar, **grouped opposing arrows** at bottom/right | decorative & styled native scrollbar | `.tal-scrollbar`, `--v`, `--h`, `__thumb`, `__arrows` |
| Compound Frame | Embedded document sub-frame inside white canvas | `.is-active` (`4px` border + 4 black corner handles), `.is-selected` (`1px` + handles), `.show-borders` | `.tal-frame`, `__handle`, `__hdr`, `__badge`, `.tal-link-loop` |
| Notebook / Place Tabs | Sharp square beveled tabs seated along the document header rule | `[aria-selected="true"]` merges into `#ffffff` canvas | `.tal-tabs`, `.tal-tab`, `.tal-tabpanel` |
| Floating Menu Palette | Vertical menu list under `#ababab` drag bar with `▶` pull-right submenus & tear-off headers | open (`aria-expanded`), hover highlight, `:disabled` dimmed | `.tal-menupalette`, `.tal-menu`, `__hdr`, `__item`, `__key`, `__sep` |
| Tool Palette | Narrow vertical strip with `[×]` header and square tool cells + right-side `▸` sub-tool strips | `[aria-pressed="true"]` yellow inset press | `.tal-palette`, `__tool`, `__glyph`, `__sub` |
| Command Button | Sharp `0px` `#dddddd` bevelled box, bold centered label | hover lift (web), pressed sunken `#bbbbbb`, focus ring, `:disabled`; `--default` adds `2px #000066` navy ring | `.tal-btn`, `--default`, `--compact`, `.tal-buttons` (`--start`) |
| Text Entry Field | Recessed `#ffffff` box covering text, email, date/time/datetime-local & textarea | `:focus` soft yellow `#fff89c` + navy ring; `[aria-invalid="true"]` crimson frame | `.tal-field`, `.tal-label`, `.tal-input`, `.tal-textarea`, `.tal-error` |
| Pop-up Menu (`<select>`) | Beveled `#dddddd` button with **bottom-center `▾` triangle** | hover, focus ring, disabled | `.tal-popup-wrap`, `.tal-select` |
| Check Box & Radio | 3D beveled square (`✓`) and circle (`●`) with bold labels | checked sunken, focus ring, disabled | `.tal-check`, `.tal-radio`, `.tal-option-group` |
| Slider | Thin recessed track, tick labels, rectangular beveled thumb | focus ring | `.tal-slider-wrap`, `.tal-slider`, `__ticks` |
| Scrolling List & Table | White bordered pane with grouped-arrow scrollbar; selected row highlights in **`#ffff00` yellow** | `[aria-selected="true"]` | `.tal-list-box`, `.tal-list`, `__btn`, `.tal-table` |
| Workspace Icons | Flat 2D documents (folded corner), stacked stationery pads, 2D folders, 3D appliances | `[aria-selected="true"]` darkens icon & highlights label in `#ffff00` | `.tal-icon-grid`, `.tal-icon`, `__art`, `__label` |
| Panel & Dialog | Compact `[×]` header bar + `#efefef` interior; `<dialog>` centers cleanly with right-aligned buttons | open modal/modeless | `.tal-panel`, `.tal-dialog`, `__hdr`, `__body` |
| Border Area | Etched `<fieldset>` box grouping related controls | static visual grouping | `.tal-border-area`, `__legend` |
| Mobile Navigation | Sticky `#dddddd` top Place bar (`≤ 820px`) with expandable command drawer | `.is-open` drawer | `.tal-mobilenav`, `__drawer` |

### Heading & title-bar rule

Reserve the document's single `<h1>` for the primary hero inside the document body (`.tal-hero__title`), and render the window title tab object name (`Kestrel_Prospectus.doc`) in a `<span>` (`.tal-window__title`) linked by `aria-labelledby`. Never place `<h1>` inside window chrome when a page hero exists; this keeps document semantics unambiguous and prevents competing top-level headings.

### Markup cheatsheet (public API)

Unprefixed classes in `example.html` are strictly for page grid layout (documented in its `<style>` comment); all UI components use `.tal-*`:

| Class | Minimal markup |
|---|---|
| `.tal`, `.tal-workspace` | `<body class="tal"><div class="tal-workspace">…</div></body>` |
| `.tal-place-bar` | `<header class="tal-place-bar"><div class="tal-place-bar__id"><span class="tal-place-bar__badge">PLACE</span><span>Studio</span></div>…</header>` |
| `.tal-window` | `<section class="tal-window"><div class="tal-window__tab"><button class="tal-window__ctrl">×</button><span class="tal-window__title">Doc</span></div><div class="tal-window__main"><div class="tal-window__body">…</div></div><div class="tal-window__dragbar"></div></section>` |
| `.tal-tabs` | `<div class="tal-tabs" role="tablist"><button class="tal-tab" role="tab" aria-selected="true">Overview</button></div>` |
| `.tal-frame` | `<article class="tal-frame is-active"><span class="tal-frame__handle tal-frame__handle--nw"></span>…<header class="tal-frame__hdr"><h2 class="tal-frame__title">Rates</h2></header>…</article>` |
| `.tal-menupalette`, `.tal-menu` | `<nav class="tal-menupalette"><div class="tal-menupalette__drag"></div><ul class="tal-menupalette__list"><li class="tal-menupalette__item"><button class="tal-menupalette__btn">File <span>▶</span></button></li></ul></nav>` |
| `.tal-palette` | `<div class="tal-palette" role="toolbar"><button class="tal-palette__tool" aria-pressed="true"><span class="tal-palette__glyph">…</span><span class="tal-palette__sub">▸</span></button></div>` |
| `.tal-btn`, `.tal-buttons` | `<div class="tal-buttons"><button class="tal-btn">Cancel</button><button class="tal-btn tal-btn--default">OK</button></div>` *(right-aligned by default; add `--start` for left)* |
| `.tal-field`, `.tal-error` | `<div class="tal-field"><label class="tal-label" for="n">Name<span class="tal-required">*</span></label><input class="tal-input" id="n" required aria-invalid="true" aria-describedby="e"><p class="tal-error" id="e">Required.</p></div>` |
| `.tal-popup-wrap`, `.tal-select` | `<div class="tal-popup-wrap"><select class="tal-select"><option>Option</option></select></div>` |
| `.tal-option-group` | `<fieldset class="tal-option-group"><legend class="tal-option-group__legend">Cover</legend><label class="tal-radio"><input type="radio" checked><span>Linen</span></label></fieldset>` *(enforces 16px bottom gap)* |
| `.tal-list-box`, `.tal-list` | `<div class="tal-list-box"><ul class="tal-list" role="listbox"><li><button class="tal-list__btn" role="option" aria-selected="true">Arches</button></li></ul></div>` |
| `.tal-btn[aria-pressed]`, `.tal-dialog[open]` (static) | `<button class="tal-btn tal-btn--compact" aria-pressed="true">Show Borders</button>` (latched toggle, sunken); `<dialog class="tal-dialog" open>` without `showModal()` stays in flow for static docs/specimens |
| `.tal-dialog` | `<dialog class="tal-dialog"><div class="tal-dialog__hdr"><span>Title</span></div><div class="tal-dialog__body"><p class="tal-dialog__msg">…</p><form method="dialog" class="tal-buttons"><button class="tal-btn tal-btn--default">OK</button></form></div></dialog>` |

### Content patterns

- **(a) Key–value rows (`.tal-kv`):** `<dl class="tal-kv"><dt>Tue – Fri</dt><dd>09:30 – 17:30</dd></dl>` — bold keys left, crisp values right.
- **(b) Price list (`.tal-pricelist`):** `<ul class="tal-pricelist"><li class="tal-pricelist__row"><span class="tal-pricelist__name">Full Leather</span><span class="tal-pricelist__price">$420.00</span><p class="tal-pricelist__desc">…</p></li></ul>` — prices render at full body size (`14px` bold monospace), never caption size.
- **(c) Hero with side facts (`.tal-hero`):** Two-column grid putting `.tal-hero__main` (`<h1>`, lead copy, actions) beside `.tal-hero__facts` (hours/vitals). Below `820px`, `.tal-hero__facts` stacks immediately after the hero intro and before all following frames.
- **(d) Address / contact block (`.tal-address`):** `<address class="tal-address">` inside a People Business Card panel and `.tal-footer`, using clickable `tel:` and `mailto:` links whose visible text is the full selectable number/address.
- **(e) Required fields & validation errors:** Visible red `*` (`.tal-required`), native `required` attribute, top `.tal-legend-req` legend, and inline `.tal-error` message connected via `aria-describedby` paired with `aria-invalid="true"` on the invalid control.
- **(f) Option groups (`.tal-option-group`):** Radio and checkbox fieldsets enforce `margin-bottom: 16px` (`--tal-option-gap`) before any following field — never collapsed to zero.
- **Footer (`.tal-footer`):** Grounded raised `#dddddd` Workspace bar at the bottom carrying contact `<address>` and concise attribution.

## Voice & copy

- **UI labels (controls, menus, buttons, tabs):** Use **Title Case**, capitalizing all words except short articles (`a`, `an`, `the`), coordinating conjunctions (`and`, `or`), and prepositions of three or fewer letters unless part of a verb phrase (`Set Up`, `Move to Trash`) (`HI_55`, `HI_67`). Keep menu names to one word (`Services`, `Document`, `Edit`) and button/menu commands to one or two verb-led words (`Make New`, `Submit Request`).
- **Page headings & sentences:** Use Title Case for major document headings (`Kestrel Bookarts & Binding`) and natural sentence case for lead paragraphs, descriptions, and inline validation messages.
- **Ellipsis rule:** Append `…` **only** to commands and menu items that open a dialog or panel requiring additional user input (`Commission a Volume…`, `Print Prospectus…`, `About Kestrel…` where interactive). Do **not** put `…` on direct navigation tabs, in-page links, or immediate one-click actions (`Make New`, `Clean Up by Name`, `OK`) (`HI_69`).
- **Object suffixes:** Instances torn from stationery append `-new` (`Commission-new`); user-created templates append `-stationery` (`HI_31`, `HI_36`).

## Interaction principles

1. **Object-action selection:** Users select the target object (icon, text range, or embedded frame) first, then apply a command or tool to it (`HI_27`, `HI_67`).
2. **In-place compound editing:** Embedded components edit live inside their containing document without launching separate monolithic apps (`HI_14`, `HI_53`).
3. **One active frame at a time:** Clicking inside a nested frame activates the deepest frame under the pointer, shows its 4pt border, and scopes menus/tools to it (`HI_53`).
4. **Stationery-first creation:** New work starts by tearing a document off a pre-configured Stationery pad rather than configuring blank files from scratch (`HI_16`, `HI_36`).
5. **Safe defaults:** The navy-bordered default button always represents the safest action that preserves user data and activates on `Return` (`HI_56`).
6. **Non-blocking feedback:** Because the environment is multitasking, avoid global busy cursors; confine progress and status feedback to the affected target (`HI_29`).
7. **Spatial stability:** Keep core menus (`Services`, `Document`, `Edit`) in a predictable order so context changes never disorient the user (`HI_67`).

## Adapting to a modern website

- **Responsive:** Below `820px`, the desktop floating rail moves below the primary document window (primary `<main>` comes first in the DOM!), `.tal-mobilenav` provides sticky Place navigation, decorative scrollbar tracks hide so content gets full width, buttons grow to `≥ 36px`, and inputs step up to `16px` to prevent mobile Safari zoom.
- **Web additions (bounded):** Subtle `#e6e6e6` hover states on buttons/tabs and visible keyboard `:focus-visible` navy rings (`#000066`) are added for modern pointer/keyboard clarity without introducing gradients or blurred shadows.
- **Accessibility:** Pure `#000000` on `#ffffff`, `#dddddd`, and `#ffff00` exceeds WCAG AAA (`14:1`–`21:1`); disabled text is darkened from raw `#898989` to `#767676` for legibility; all interactive widgets use native `<button>`, `<select>`, `<input>`, `<dialog>`, and ARIA roles, and `prefers-reduced-motion` disables transitions.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using Windows 95 teal desktop or Mac Platinum rounded corners | Keep a neutral stone backdrop (`#c8c8c4`), `#dddddd` chrome, and crisp `0px` square corners |
| Putting the Pop-up Menu arrow on the right edge | Taligent's Pop-up Menu places a centered `▾` triangle along the **bottom edge** (`.tal-popup-wrap`) |
| Highlighting selected list rows in royal blue | CommonPoint highlights active text, list items, and selected fields in **bright yellow (`#ffff00`)** with `#000000` ink |
| Omitting the heavy navy border on default buttons | Default actions always carry the distinct `2px #000066` outer border (`.tal-btn--default`) |
| Treating windows as flat cards without compound frames or palettes | Showcase clickable **4pt-bordered embedded frames** with black corner handles, a **floating Menu Palette** with `#ababab` drag bar, and **grouped scrollbar arrows** |
| Putting `<h1>` in the window title tab AND another `<h1>` in the hero | Keep the title tab as a `<span>` and reserve the single `<h1>` for `.tal-hero__title` |

## Legal

All text in this skill is original paraphrase of historical UI design concepts; do not copy Taligent manual prose or reuse Taligent, Apple, IBM, or HP logos, artwork, or proprietary fonts. **IBM Plex Sans** and **IBM Plex Mono** are freely licensed under the SIL Open Font License (OFL). Describe sites built with this kit as "inspired by Taligent CommonPoint (1995)" and never imply affiliation with or endorsement by Apple, IBM, HP, or Taligent.
