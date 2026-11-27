---
name: ui-style-macintosh-1987
description: Use when styling, theming or branding a website/app to look like Classic Macintosh (Apple Desktop Interface, 1987) — e.g. "Classic Mac", "System 6", "1987 Macintosh", "1-bit monochrome Mac UI", "striped title bar", "double-ring default button".
---

# Classic Macintosh (Apple Desktop Interface, 1987)

## Overview

The 1987 Apple Desktop Interface defines the iconic **1-bit black-and-white** Macintosh aesthetic: a crisp white menu bar pinned across the top of a **50% stippled gray desktop**, sharp 1px-bordered white windows topped by **six horizontal title-bar pinstripes** with white cutouts for the close box, centered title, and zoom box, **rounded-rectangle push buttons** with a bold **3px outer ring** on the default action, and **double-framed alert boxes**. Depth comes strictly from 1px black lines, hard 1–2px drop shadows, stippled dithering, and instant black/white inversion—never gradients or blur.

Source: [Apple Human Interface Guidelines: The Apple Desktop Interface (1987) on aresluna.org](https://aresluna.org/ui-style-guides/Apple%20historic/Apple%20Human%20Interface%20Guidelines%20-%20The%20Apple%20Desktop%20Interface%20(2nd%20printing,%201987).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `styles/macintosh-1987/`), because every `ui-style-*` skill uses those same filenames.
2. Load `tokens.css` first, then `components.css` (`tokens.css` imports Pixelify Sans, IBM Plex Sans, and IBM Plex Mono from Google Fonts and sets `color-scheme: light` on `:root`).
3. Put `class="mac87"` on `<body>` for the 50% stippled desktop surface, box sizing, and scoped link styles. No dark theme exists—the 1987 specification explicitly builds all standard interface chrome in black ink on white surfaces.
4. **Read `example.html` for markup patterns before building.** It demonstrates the menu bar with interactive pull-downs, active vs. inactive windows, Finder info bar, tabs, 1-bit pattern palette, Note Pad desk accessory, desktop icons, alert dialogs, form validation, and all six content patterns.

## Quick reference

| Token | Value | Role / Note |
|---|---|---|
| `--mac87-white` / `--mac87-black` | `#ffffff` / `#000000` | Primary window surface and chrome ink (stated, pp. 32–35) |
| `--mac87-stipple-dark` | `#888888` on `#ffffff` | 50% checkerboard desktop dither (observed, Fig. 2-1) |
| `--mac87-scroll-dot` | `#aaaaaa` on `#ffffff` | Lighter stippled scroll-bar gray area (observed, Fig. 3-7) |
| `--mac87-ink-dim` | `#767676` | Dimmed disabled items—WCAG AA ≥ 4.5:1 (adapted) |
| `--mac87-font-sys` | `"Pixelify Sans", "IBM Plex Sans", sans-serif` | Chicago substitute for menus, title bars, buttons |
| `--mac87-font-body` | `"IBM Plex Sans", sans-serif` | Geneva substitute for prose, labels, inputs |
| `--mac87-font-mono` | `"IBM Plex Mono", monospace` | Monaco substitute for prices, specs, status bars |
| `--mac87-menubar-h` | `28px` | Top menu bar (stated `MBarHeight = 20px` p. 128, adapted) |
| `--mac87-titlebar-h` | `24px` | Active title bar with 6 horizontal 1px pinstripes (observed, Fig. 3-3) |
| `--mac87-scrollbar-w` | `16px` | Scroll bar shaft width (observed, Fig. 3-7) |
| `--mac87-radius-btn` | `6px` | Rounded-rectangle push button; windows stay `0px` |
| `--mac87-default-ring` | `3px` | Outer default-button ring over `1px` white gap (observed, Fig. 3-15) |
| `--mac87-group-gap` | `18px` | Enforced space after radio/checkbox groups (adapted from p. 57) |

## Typography

- **Original system fonts:** **12-point Chicago** (heavy vertical bitmap sans) for the menu bar, pull-down menus, window titles, buttons, and dialog prompts (stated, p. 86); **Geneva** (9–12pt sans) for Finder icon labels, status bars, and general UI copy; **Monaco** for fixed-width data. Never embed proprietary Apple system fonts.
- **Freely licensed web substitutes (OFL):**
  - **Pixelify Sans** (`--mac87-font-sys`, weights 500/600/700) — captures Chicago's chunky pixel-grid stems and mixed-case legibility for chrome (menu bar, title bars, push buttons, tabs, alert titles).
  - **IBM Plex Sans** (`--mac87-font-body`, weights 400/500/600/700) — replaces Geneva for body paragraphs, form inputs, and option labels so multi-line reading stays crisp.
  - **IBM Plex Mono** (`--mac87-font-mono`, weights 400/600) — replaces Monaco for prices, Finder status counts, tabular hours, and studio addresses.
- **Scale by role:** Menu bar & active window titles `15px` bold (`--mac87-text-sys`); body text, menu items, buttons, and prices `14px` (`--mac87-text-m`); tables, descriptions, and specs `13px` (`--mac87-text-s`); Finder status bars and icon labels `12px` (`--mac87-text-xs`); hero `<h1>` `clamp(24px, 3.4vw, 32px)`.

## Colour

Chapter 2 (*Color*, pp. 30–35) establishes two binding rules: **design first in black and white**, and **keep standard interface chrome free of color**.

| Role | Value | Usage |
|---|---|---|
| Window & control surface | `#ffffff` | Menu bar, window interiors, buttons, inputs, dialogs |
| Primary ink & outlines | `#000000` | Text, 1px window/control borders, pinstripes, hard drop shadows |
| Selection / pressed fill | `#000000` bg, `#ffffff` ink | Highlighted menu titles/items, pressed buttons, selected table rows & icons |
| Desktop pattern | 50% checkerboard (`#888888` / `#ffffff`) | Classic Finder desktop background (`body.mac87`) |
| Scroll-bar shaft | Lighter checkerboard (`#aaaaaa` / `#ffffff`) | Scroll-bar "gray area" behind the white scroll box |
| Disabled / dimmed ink | `#767676` | Dimmed menu commands and disabled controls (never removed from menus) |
| Dotted separator | `#888888` (`1px dotted`) | Menu group dividers, key–value rows, table rows |

- **No bevels, no gradients, no blurred drop shadows.** Three-dimensionality is strictly 1-bit: a `1px` black frame plus a crisp `1px`–`2px` solid black offset shadow (`box-shadow: 2px 2px 0 #000`).

## Layout & spacing

- **Desktop canvas:** Center primary windows inside `.mac87-desktop` (`max-width: 1020px`, `18px 16px 32px` padding) over the stippled background. Never use `vh`/`dvh`/`svh` on `html`, `body`, or full-page wrappers; use `min-height: 100%` so content dictates height.
- **Window chrome geometry:** Active title bar `24px` tall with six `1px` horizontal stripes (`11px` total height) interrupted by white cutouts around the `13×13px` close box (`left: 9px`), centered title, and `13×13px` zoom box (`right: 9px`). Scrollbar channel is `16px` wide with `16×16px` arrow boxes and a `16px` white scroll box.
- **Dialog & form flow (pp. 58–61):** Place the most important information and controls at top-left, flowing down to the **default action button in the lower-right**. Separate individual fields by `12px` (`--mac87-field-gap`) and separate option groups from subsequent fields by `18px` (`--mac87-group-gap`, never `0`).
- **Buttons:** Minimum `72px` wide and `30px` tall (`20px` classic height adapted for pointer/touch ergonomics), `12px` gap between sibling buttons, and `4px` outer margin on `.mac87-btn--default` so the `3px` outer ring never clips.

## Components

| Component | Appearance | States | Classes |
|---|---|---|---|
| Menu bar & pull-downs | Full-width white bar, `1px` bottom rule; menus have `1px` frame + `2px` hard shadow, dotted dividers, `✓` column, right-aligned `⌘` keys | hover/open = solid `#000` invert; disabled = dimmed `#767676` (stays visible) | `.mac87-menubar`, `__list`, `__item`, `__trigger`, `__status`, `.mac87-menu`, `__sep`, `__cmd`, `__key` |
| Document window | Sharp `0px` box, `1px` black border + `2px` hard shadow; 6-pinstripe title bar, close box, zoom box, optional double-ruled Finder info bar | active (stripes + boxes + active scrollbars) vs. inactive (`.mac87-window--inactive`: plain white title bar, hidden boxes & blank scrollbars) | `.mac87-window`, `--inactive`, `__titlebar`, `__title`, `.mac87-closebox`, `.mac87-zoombox`, `.mac87-infobar`, `__body` |
| Scrollbar & size box | `16px` right/bottom channels, hollow arrow boxes, stippled track, white scroll box, overlapping-squares size box; styled native `.mac87-scrollbox` | arrow pressed = invert; inactive window = blank white track | `.mac87-scrollframe`, `.mac87-scrollbar`, `__arrow`, `__track`, `__thumb`, `.mac87-hscroll`, `.mac87-sizebox`, `.mac87-scrollbox` |
| Desk accessory (Note Pad) | Compact window with stacked-page double bottom border, centered page number, and clickable bottom-left folded dog-ear corner | active/inactive window states; dog-ear hover tint | `.mac87-notepad__body`, `__heading`, `__foot`, `__dogear`, `__page` |
| Push button & default | `6px` rounded rectangle, `1px` black border; `.mac87-btn--default` adds `1px` white gap + `3px` solid black outer ring | hover = `#f0f0f0` (web cue); active = solid `#000` invert; focus = `2px` outline; disabled = `#767676` | `.mac87-btn`, `.mac87-btn--default`, `.mac87-buttons` (right-aligned default), `--start` |
| Text field & date/time | Sharp `0px` box, `1px` black border, white fill; covers `input[type=date\|time\|datetime-local]` and `textarea` | focus = `2px` inset black border; `aria-invalid="true"` = `2px` border + hard shadow; disabled = dimmed | `.mac87-field-row`, `.mac87-label`, `.mac87-field`, `.mac87-req`, `.mac87-legend`, `.mac87-error` |
| Pop-up menu (select) | Shadowed `1px` white rectangle (`2px 2px 0 #000` hard shadow) per Fig. 3-43 | `:focus-within` inverts adjacent `.mac87-label` to white-on-black (Fig. 3-44) | `.mac87-popup-row`, `.mac87-select` |
| Check box & radio | `14×14px` square with **diagonal `X`** when checked (Fig. 3-11); `14×14px` circle with `6px` black dot when selected | active = inner stroke; disabled = dimmed; grouped in bordered `<fieldset>` | `.mac87-optgroup`, `__list`, `.mac87-option`, `.mac87-check`, `.mac87-radio` |
| Modal dialog / alert | `<dialog>` with double frame (`1px` outer + `2px` white gap + `2px` inner), left 1-bit Note/Caution/Stop icon, right message, lower-right buttons | default safest button doubly outlined | `.mac87-alert`, `__inner`, `__grid`, `__icon`, `__title`, `__msg` |
| Tabs & pattern palette | Bordered horizontal tab strip (web adaptation of Mac palettes); grid palette of 1px cells (Fig. 3-45) | selected (`aria-selected="true"` / `aria-pressed="true"`) = solid `#000` invert | `.mac87-tabs`, `.mac87-tab`, `.mac87-tabpanel`, `.mac87-palette`, `__cell` |
| Finder list / table | Crisp `1px` framed table with solid header rule and dotted row dividers | hover = `#efefef`; `aria-selected="true"` = solid `#000` invert | `.mac87-table-wrap`, `.mac87-table` |
| Desktop icons | `36px` 1-bit monochrome SVG icon with white-backed caption label | selected (`aria-pressed="true"`) = inverted black caption pill | `.mac87-icons`, `.mac87-icon`, `__glyph`, `__label` |
| Mobile navigation | Menu bar wraps cleanly below `640px`, hides secondary status clock, constrains dropdown width to `calc(100vw - 16px)` | expanded trigger inverts solid black | `.mac87-menubar`, `.mac87-mobile-toggle` |

### Heading & title-bar semantics rule

In a Classic Macintosh website, **the active window's `.mac87-window__title` is window chrome (`<span>`), and the page's sole `<h1>` lives inside `.mac87-hero__title` at the top of the primary window body** (secondary windows such as desk accessories use `<h2 class="mac87-window__title">`). Only if a single-window microsite omits a hero banner should the active window's `.mac87-window__title` carry `<h1>`—never both. `example.html` follows this rule strictly.

### Content patterns & markup cheatsheet (public API)

Every `.mac87-*` class used in `example.html`:

| Pattern / Class | Minimal markup |
|---|---|
| Base & skip | `<body class="mac87"><a class="mac87-skip" href="#main-window">Skip</a>…` |
| Menu bar & menu | `<header class="mac87-menubar"><ul class="mac87-menubar__list"><li class="mac87-menubar__item"><button class="mac87-menubar__trigger" aria-expanded="false">File</button><ul class="mac87-menu" hidden><li><button class="mac87-menu__cmd"><span>Open…</span><span class="mac87-menu__key">⌘O</span></button></li><li class="mac87-menu__sep"></li></ul></li></ul><div class="mac87-menubar__status">Ready</div></header>` |
| Desktop & window | `<main class="mac87-desktop"><section class="mac87-window"><div class="mac87-window__titlebar"><button class="mac87-closebox" aria-label="Close"></button><span class="mac87-window__title">Title</span><button class="mac87-zoombox" aria-label="Zoom"></button></div><div class="mac87-infobar"><span>3 items</span></div><div class="mac87-scrollframe"><div class="mac87-window__body">…</div><div class="mac87-scrollbar" aria-hidden="true"><button class="mac87-scrollbar__arrow">…</button><div class="mac87-scrollbar__track"><div class="mac87-scrollbar__thumb"></div></div><button class="mac87-scrollbar__arrow">…</button></div></div><div class="mac87-hscroll" aria-hidden="true"><div class="mac87-hscroll__arrow">…</div><div class="mac87-hscroll__track"><div class="mac87-hscroll__thumb"></div></div><div class="mac87-hscroll__arrow mac87-hscroll__arrow--right">…</div><div class="mac87-sizebox"></div></div></section></main>` (add `.mac87-window--inactive` for background windows) |
| Tabs & palette | `<div class="mac87-tabs" role="tablist"><button class="mac87-tab" role="tab" aria-selected="true">Tab</button></div><div class="mac87-tabpanel" role="tabpanel">…</div>` / `<div class="mac87-palette"><button class="mac87-palette__cell" aria-pressed="true">White</button></div>` |
| Buttons | `<div class="mac87-buttons"><button class="mac87-btn">Cancel</button><button class="mac87-btn mac87-btn--default">OK</button></div>` (right-aligned by default; add `.mac87-buttons--start` for left) |
| Note Pad DA | `<section class="mac87-window mac87-window--inactive"><div class="mac87-window__titlebar"><h2 class="mac87-window__title">Note Pad</h2></div><div class="mac87-notepad__body"><p class="mac87-notepad__heading">Notes</p>…</div><div class="mac87-notepad__foot"><button class="mac87-notepad__dogear" aria-label="Turn page"></button><span class="mac87-notepad__page">1</span></div></section>` |
| Table & icons | `<div class="mac87-table-wrap"><table class="mac87-table"><thead><tr><th>Name</th></tr></thead><tbody><tr aria-selected="true"><td>Caslon</td></tr></tbody></table></div>` / `<div class="mac87-icons"><button class="mac87-icon" aria-pressed="false"><svg class="mac87-icon__glyph">…</svg><span class="mac87-icon__label">Disk</span></button></div>` |
| Alert dialog | `<dialog class="mac87-alert"><div class="mac87-alert__inner"><div class="mac87-alert__grid"><svg class="mac87-alert__icon">…</svg><div><h2 class="mac87-alert__title">Caution</h2><p class="mac87-alert__msg">Message</p></div></div><form method="dialog" class="mac87-buttons"><button class="mac87-btn">Clear</button><button class="mac87-btn mac87-btn--default">Don't Clear</button></form></div></dialog>` |
| Hierarchical item | `<button class="mac87-menu__cmd"><span>Font</span><span class="mac87-menu__sub" aria-hidden="true">▶</span></button>` (only for lists of related items, Fig. 3-41) |
| Pop-up menu (open) | `<ul class="mac87-menu mac87-menu--popup" role="listbox"><li><button class="mac87-menu__cmd" role="option" aria-checked="true">Lettra</button></li></ul>` (drawn in flow; current item checked) |
| Pressed button (static) | `<button class="mac87-btn is-pressed">OK</button>` (same inversion as `:active`) |
| Disabled option | `<label class="mac87-option"><input class="mac87-check" type="checkbox" disabled><span>Foil</span></label>` (label dims automatically) |
| Static alert | `<dialog class="mac87-alert mac87-alert--static" open>…</dialog>` (alert markup drawn in place for docs) |
| Dial (slider) | `<input class="mac87-dial" type="range" min="0" max="100" value="40">` (scroll-bar-style dial, p. 57) |
| Progress dial | `<div class="mac87-progress"><div class="mac87-progress__bar"><div class="mac87-progress__fill" style="width:60%"></div></div><span class="mac87-progress__label">Time remaining: about a minute.</span></div>` (Fig. 3-49) |
| **(a) Key–value rows** | `<dl class="mac87-kv"><div><dt>Mon – Fri</dt><dd>8:30 AM – 5:30 PM</dd></div></dl>` |
| **(b) Price list** | `<ul class="mac87-pricelist"><li><div class="mac87-pricelist__row"><h3 class="mac87-pricelist__name">Business Cards</h3><span class="mac87-pricelist__price">$95.00</span></div><p class="mac87-pricelist__desc">Details…</p></li></ul>` (price strictly body size `14px`, never caption size) |
| **(c) Hero + side facts** | `<div class="mac87-hero"><div><p class="mac87-hero__kicker">Est. 1987</p><h1 class="mac87-hero__title">Alder Press</h1><p class="mac87-hero__lead">…</p></div><aside class="mac87-hero__facts"><h2 class="mac87-hero__facts-title">Hours</h2>…</aside></div>` (on mobile `<720px`, `.mac87-hero__facts` stacks directly under the lead and before subsequent sections) |
| **(d) Address / contact** | `<address class="mac87-address">418 NW 11th Ave, Portland, OR<br><a href="tel:+15035550194">(503) 555-0194</a><br><a href="mailto:press@alderpress.example">press@alderpress.example</a></address>` |
| **(e) Required & errors** | `<p class="mac87-legend"><span class="mac87-req">*</span> Required fields</p><div class="mac87-field-row"><label class="mac87-label" for="n">Name<span class="mac87-req">*</span></label><input class="mac87-field" id="n" required aria-invalid="true" aria-describedby="n-e"><p class="mac87-error" id="n-e">Enter your name.</p></div>` |
| **(f) Option groups & pop-up** | `<div class="mac87-popup-row"><label class="mac87-label" for="p">Press:</label><select class="mac87-select" id="p">…</select></div><fieldset class="mac87-optgroup"><legend>Stock</legend><div class="mac87-optgroup__list"><label class="mac87-option"><input class="mac87-radio" type="radio"><span>Lettra</span></label><label class="mac87-option"><input class="mac87-check" type="checkbox"><span>Deboss</span></label></div></fieldset>` |
| Section title & footer | `<h2 class="mac87-section-title">Rates</h2>` / `<footer class="mac87-footer"><span>Alder Press</span><span>Colophon</span></footer>` (single crisp bordered white status strip) |

## Voice & copy

- **Capitalisation scope:** Use **Title Case** for menu titles, menu items, push buttons, window titles, and section headings (`Save As…`, `Don't Clear`, `Request a Quote`). Use **sentence case** for alert messages, form hints, option descriptions, and body copy (`Are you sure you want to erase all entries in the estimate form?`).
- **Ellipsis rule (`…`):** Append an ellipsis **only** to menu commands or buttons that require additional user input in a dialog or form before completing (`Print Price Sheet…`, `Request a Quote…`, `About Alder Press…`). Omit ellipses on immediate actions (`Close Window`, `Copy Studio Address`), confirmation alerts triggered by another action, and standard in-page navigation links.
- **Button labels (pp. 56, 59, 62):** Prefer specific result verbs (`Erase`, `Don't Clear`, `Submit Estimate`) over generic `Yes`/`No`. Always name the abort button `Cancel` when aborting a command; reserve the doubly-outlined default for the **safest or likeliest** choice.
- **Alert wording (pp. 14, 61–62):** Write from the user's point of view in plain, polite, non-technical language that states the consequence and lets the user resolve it without consulting a manual.

## Interaction principles

- **See-and-point over remember-and-type (pp. 4–5):** Present choices visibly in menus, palettes, and controls; keep `⌘` shortcuts as optional accelerators, never the only path.
- **Perceived stability (p. 8):** Keep the menu bar and window landmarks stationary. Dim unavailable commands rather than deleting them so spatial memory never breaks.
- **Direct manipulation & immediate feedback (pp. 4, 7):** Invert menu titles, buttons, and selected rows instantaneously so every click confirms contact.
- **User control & forgiveness (pp. 7–8, 13):** Let the user initiate and undo actions; warn with a Caution alert before irreversible clears and make the safe option the default.
- **Modelessness (pp. 12–13):** Avoid trapping users in modal dialogs unless a decision must finish first; keep secondary tools (like the Note Pad) open as independent windows.
- **WYSIWYG clarity (p. 6):** Preview formatting choices directly (as with the pattern swatch strip) rather than hiding outcomes behind codes.
- **Design for monochrome first (p. 32):** Never rely on color alone—pair every state with border weight, pattern, icon shape, or text.

## Adapting to a modern website

- **Responsive layout:** Collapse desktop multi-window grids (`.workspace-grid`) to a single column below `820px`, hide decorative side scrollbars below `640px` so native touch scrolling owns the full width, and ensure hero side facts stack before subsequent sections.
- **Web additions (bounded):** Classic 1987 Macintosh had no hover state on buttons or links and used 20px-tall controls. On the web, add only a restrained `#f0f0f0` button hover tint (keeping full black inversion for `:active`/selected), bump tap targets to `30px+`, and provide crisp `:focus-visible` `2px` black outlines.
- **Accessibility:** Pure `#000` on `#fff` delivers 21:1 contrast; dimmed disabled ink uses `#767676` (4.54:1 AA). Use real `<button>`, `<dialog>`, `<address>`, `<fieldset>`, `role="tablist"`, and `aria-describedby` errors; respect `prefers-reduced-motion`.
- **Scope of application:** Works best as a full-page editorial, portfolio, or studio site where the desktop + active window frame the whole experience—or selectively as an embedded interactive specimen widget.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using checkmarks (`✓`) inside 1987 checkboxes | Classic 1987 Macintosh checkboxes draw a **diagonal `X`** (Fig. 3-11); reserve `✓` for active menu items. |
| Drawing pinstripes on inactive windows | Only the **active** window shows title-bar pinstripes, close/zoom boxes, and scrollbar arrows/stipple (Fig. 3-4). |
| Using blurred CSS shadows or Mac OS 8/Platinum gray bevels | Keep chrome pure `#ffffff` and `#000000` with crisp `0px`-blur `1px–2px` hard shadows. |
| Omitting the `1px` white gap inside the default button's `3px` ring | Render `.mac87-btn--default` with `box-shadow: 0 0 0 1px #fff, 0 0 0 4px #000` and `4px` margin. |
| Removing unavailable menu commands | Keep them visible and dimmed (`disabled` / `#767676`) so menu positions stay stable (p. 65). |
| Setting bare `.mac87 a { color: ... }` globally | Scope links to `.mac87 a:not([class])` and `.mac87-address a` so menu items and button links never break inversion. |
| Making the destructive action the default button | Always double-outline the **safest** response (`Don't Clear`, `Cancel`) in the lower-right corner (Fig. 3-15). |

## Legal

All guidance here is paraphrased in original words from the 1987 book; never paste guideline text verbatim. Do not use the Apple logo, Chicago/Geneva/Monaco font binaries, or trademarked Apple icons (use neutral geometric marks like `❖` and original 1-bit SVGs). Describe resulting sites as "inspired by the Classic Macintosh / Apple Desktop Interface (1987)" and never imply affiliation with or endorsement by Apple Inc.
