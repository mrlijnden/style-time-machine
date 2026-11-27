---
name: ui-style-ibm-cua
description: Use when styling, theming or branding a website/app to look like IBM SAA Common User Access / CUA '91 (OS/2 2.x Workplace Shell, 1993) — e.g. "IBM CUA style", "OS/2 Workplace Shell UI", "CUA notebook tabs", "1993 IBM desktop look", "action bar with mnemonics", "chiseled 3D grey windows".
---

# IBM SAA Common User Access / CUA '91 (IBM, 1993)

## Overview

IBM Common User Access (CUA '91), codified in *Object-Oriented Interface Design: IBM Common User Access Guidelines* (1993) and realized in the OS/2 2.x Workplace Shell, defines an orthogonal, businesslike object-oriented desktop. Its three signature traits are **chiseled light-grey (`#cccccc`) windows with deep IBM navy (`#000080`) active title bars and left-aligned push button rows**, the iconic **CUA Notebook control** (a spiral-bound stack of fanned white pages with protruding divider tabs and `Page N of M` turn arrows), and **explicit object views** (Icon, Tree, Details) paired with underlined keyboard mnemonics and diagonal in-use hatching on open objects.
Source: [Object-Oriented Interface Design: IBM Common User Access Guidelines (1993) on aresluna.org](https://aresluna.org/ui-style-guides/IBM/Object-Oriented%20Interface%20Design%20IBM%20Common%20User%20Access%20Guidelines%20(1993).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (for example, `css/ibm-cua/`), because every `ui-style-*` skill ships files with those same names.
2. Load `tokens.css` first (it imports IBM Plex Sans and IBM Plex Mono from Google Fonts), then `components.css`.
3. Add `class="cua"` to `<body>`. The default stylesheet declares `color-scheme: light` and renders the classic OS/2 2.x / CUA '91 color palette; add `data-theme="mono"` on `<html>` to switch to the 1993 printed-manual grayscale theme.
4. **Read `example.html` for markup patterns before building.** It demonstrates a Workplace desktop strip with in-use hatching, a primary window with Action Bar menus, an interactive spiral-bound CUA Notebook, Container views (Details / Tree / Icons), Value Set, Spin Button, Slider, Message Box `<dialog>`, and all six content patterns.

## Quick reference

| Token | Value | Source status |
|---|---|---|
| `--cua-desktop` | `#5b7c94` (`#b8b8b8` in `mono`) | observed (OS/2 2.x / book plates) |
| `--cua-surface` | `#cccccc` | sampled (`#cecacb` in guide plates) |
| `--cua-page` | `#ffffff` | sampled (`#fefefe` in guide plates) |
| `--cua-field-on-page` | `#e2e2e2` | observed (Fig. 58) |
| `--cua-title-active` | `#000080` (`#525252` in `mono`) | observed (OS/2 2.x / book plates) |
| `--cua-bevel-light` / `-shadow` | `#ffffff` / `#7f7f7f` | observed (Figs. 50, 142) |
| `--cua-border` / `--cua-radius` | `#000000` / `0px` | observed (orthogonal CUA geometry) |
| `--cua-font` / `--cua-mono` | IBM Plex Sans / IBM Plex Mono | web substitute (SIL OFL) |
| `--cua-text-sm` / `-base` | `13px` / `14px` | adapted from 10pt System Proportional |
| `--cua-space-group` | `16px` | adapted (enforced option-group gap) |

## Typography

- **Original system fonts:** IBM System Proportional (a sturdy grotesque bitmap face) and Helv (`10pt`) for title bars, menu bars, push buttons, notebook tabs, and labels; System Monospaced for tabular data and counters. Never embed proprietary OS/2 or Presentation Manager bitmap fonts.
- **Freely licensed web substitutes:** **IBM Plex Sans** (400/500/600/700, SIL OFL via Google Fonts) for all UI chrome, headings, and prose; **IBM Plex Mono** (400/500/600, SIL OFL) for tabular columns, fee figures, spin inputs, and keyboard shortcut hints.
- **Scale by role:**
  - Title bar: `13px` semibold (`600`), white on active navy (`#000080`), single-line clipped on the right (CUA p. 511).
  - Menu bar & pull-down menus: `13px` medium (`500`), underlined single-character mnemonic (`<u class="cua-mnem">`).
  - Hero / page masthead (`<h1>`): `clamp(20px, 2.6vw, 26px)` bold (`700`).
  - Body text, entry fields, price figures: `14px` regular/bold, line-height `1.42`.
  - Status area, information area, captions: `12px`.

## Colour

| Role | Color theme (default) | Monochrome book (`data-theme="mono"`) |
|---|---|---|
| Workplace backdrop | `#5b7c94` with subtle `#527289` dot grid | `#b8b8b8` with `#aeaeae` grid |
| Window chrome / controls | `#cccccc` (`#dcdcdc` lifted, `#b4b4b4` recessed) | `#cccccc` |
| Client / notebook page | `#ffffff` | `#ffffff` |
| Active title bar & selection | `#000080` fill, `#ffffff` ink | `#525252` title / `#262626` selection |
| Inactive title bar | `#7a7a7a` fill, `#e8e8e8` ink | `#7a7a7a` |
| Primary / disabled ink | `#000000` / `#6e6e6e` | `#000000` / `#6e6e6e` |
| Validation error / warning | `#a80000` (on `#fff2f2`) / `#7a4b00` | `#a80000` / `#7a4b00` |

- **How 3D bevels are built:** Every raised control (push button, window frame, scrollbar thumb, system menu button) uses a crisp `1px solid #000000` outer border plus `inset 1px 1px 0 #ffffff` (top/left light) and `inset -1px -1px 0 #7f7f7f` (bottom/right shadow). Pressed states swap light and shadow. Recessed controls (entry fields, scroll panes, value-set wells) put `#7f7f7f` on top/left and `#ffffff` on bottom/right. No blurred drop shadows or gradients.

## Layout & spacing

- **Window anatomy (Fig. 142, pp. 500–502):** Stack elements top-to-bottom inside a `4px` beveled sizing border (`--cua-frame-w`): Title Bar (`28px`) → Action Bar / Menu Bar → optional Status Area (`5px 10px`) → Client Area (`14px` padding) → Information Area at the bottom edge.
- **Push button alignment (p. 402):** Place window-level push buttons horizontally at the bottom of the window, **left-justified** (`gap: 10px`), default button first, `Help` last. Page-specific buttons live inside the notebook page; notebook-wide buttons sit below the notebook outside its frame (p. 364).
- **Control alignment (p. 500):** Left-align entry controls in a clean vertical column (`170px` label track + `12px` gap on desktop). Never clip a field at the edge of an unscrollable window.
- **Minimum sizes & gaps:** Push buttons `min-width: 84px`, `min-height: 30px` (`38px` below `760px`); entry fields `30px` tall; `12px` vertical rhythm between form rows; `16px` (`--cua-space-group`) mandatory bottom margin after every option group (`.cua-optgroup`).

## Components

| Component | Appearance | States | Class(es) |
|---|---|---|---|
| Workplace & Desktop Icons | Slate-teal backdrop + clickable icons; open objects show **diagonal in-use hatching** | default, selected, `--in-use` | `.cua-workplace`, `.cua-desktop-bar`, `.cua-icon`, `.cua-icon--in-use` |
| Window & Title Bar | `4px` beveled frame, `[▾_]` system menu left, 16px icon, `Object - View` title, min/max boxes right | active navy / `.cua-titlebar--inactive` | `.cua-window`, `.cua-window__inner`, `.cua-titlebar`, `.cua-sysmenu`, `.cua-winbtns`, `.cua-winbtn--min`, `--max` |
| Action Bar & Menus | Grey bar with underlined mnemonics; crisp 3D pull-downs with shortcuts & rules | hover/expanded navy invert, `:disabled` dimmed | `.cua-menubar`, `.cua-menubar__item`, `.cua-menu`, `.cua-menu__item`, `.cua-menu__sep` |
| Status & Information Areas | Top white metadata strip; bottom grey contextual explanation bar | live text updates | `.cua-status`, `.cua-infoarea` |
| CUA Notebook | Left spiral spine, white sheet with fanned right/bottom paper edges, right protruding divider tabs, `Page N of M [◀][▶]` | active tab navy + inner dotted white ring, disabled arrows | `.cua-notebook`, `__spine`, `__sheet`, `__page`, `__footer`, `__pager`, `__arrow`, `__tabs`, `__tab` |
| Push Button | Raised 3D grey rectangle (`0px` radius) with mnemonic | hover lightens, `:active` sinks, `--default` thick `2px #000` ring, `:disabled` | `.cua-btn`, `.cua-btn--default`, `.cua-btn--sm`, `.cua-btnrow` (`--end`) |
| Entry Field & Date/Time | Recessed 1px box (`#ffffff` on grey, `#e2e2e2` on white notebook page via `--on-page`), covers `date`/`time`/`datetime-local` | focus `2px` navy ring, `[aria-invalid="true"]` red border & tint | `.cua-field`, `.cua-field--on-page`, `.cua-field-row`, `.cua-label`, `.cua-error` |
| Spin Button | Monospace numeric entry + stacked 3D `[▲][▼]` buttons | active bevel invert | `.cua-spin`, `__input`, `__btns`, `__btn` |
| Drop-Down Combo | Native `<select>` styled with CUA `[▾_]` raised cap button | focus navy outline | `.cua-combo`, `__select`, `__btn` |
| Check Box & Radio | 3D beveled square (`✓`) / circle (`•`), underlined mnemonic | checked, focus dotted outline | `.cua-check`, `.cua-radio`, `.cua-optgroup` |
| Value Set | Recessed matrix of raised 3D graphical/code tiles | `[aria-pressed="true"]` thick `2px #000` + navy inner ring | `.cua-valueset`, `__cell`, `__code` |
| Slider | Track with tick labels + `[◂][▸]` fine-step buttons | active drag / click | `.cua-slider`, `__bar`, `__input`, `__ticks` |
| Container Views & Scrollbar | Selectable Details table, expandable `[+]/[-]` Tree, Icon grid; recessed `#989898` shaft + 3D thumb | `.is-selected` navy row, hover tint | `.cua-viewbar`, `.cua-scrollpane`, `.cua-details`, `.cua-tree`, `.cua-iconview` |
| Message Window | Native `<dialog>` with CUA title bar, `i` / `!` / `?` badge, left-aligned buttons | modal backdrop, Escape closes | `.cua-dialog`, `__body`, `__actions`, `.cua-msgicon--info`, `--warn`, `--action` |
| Mobile Navigation | Action bar wraps cleanly; notebook tabs switch to a horizontal strip above the sheet below `760px` | touch targets ≥ `36px` | responsive rules in `.cua-menubar`, `.cua-notebook` |

### Heading & title-bar rule

In web pages framed inside a primary CUA window, keep `<div class="cua-titlebar__title">` as window-chrome decoration (`Object Name - View Name`) and place the single document `<h1>` in `.cua-hero__title` inside the client area; secondary windows and dialogs use `<h2 class="cua-titlebar__title">`. (If an application view has no hero masthead, the primary title bar may hold the sole `<h1>` — never both.) `example.html` follows this rule strictly.

### Markup cheatsheet (public API)

All `.cua-*` classes used in `example.html` (unprefixed classes in `example.html` are page-layout helpers only):

| Class | Minimal markup |
|---|---|
| `.cua`, `.cua-workplace` | `<body class="cua"><main class="cua-workplace">…</main></body>` |
| `.cua-desktop-bar`, `.cua-icon` | `<nav class="cua-desktop-bar"><button class="cua-icon cua-icon--in-use is-selected"><span class="cua-icon__glyph">…</span><span class="cua-icon__label">Notebook</span></button></nav>` |
| `.cua-window`, `.cua-titlebar` | `<section class="cua-window"><div class="cua-window__inner"><header class="cua-titlebar"><button class="cua-sysmenu"><span class="cua-sysmenu__glyph"></span></button><div class="cua-titlebar__main"><span class="cua-titlebar__icon">…</span><div class="cua-titlebar__title">Object - View</div></div><div class="cua-winbtns"><button class="cua-winbtn cua-winbtn--min"></button><button class="cua-winbtn cua-winbtn--max"></button></div></header>…</div></section>` |
| `.cua-menubar`, `.cua-menu` | `<nav class="cua-menubar"><div class="cua-menubar__group"><button class="cua-menubar__item" aria-expanded="false"><u class="cua-mnem">P</u>ractice</button><ul class="cua-menu" hidden><li><button class="cua-menu__item"><span>Open…</span><span class="cua-menu__shortcut">Ctrl+O</span></button></li><li><hr class="cua-menu__sep"></li></ul></div></nav>` |
| `.cua-status`, `.cua-client`, `.cua-infoarea` | `<div class="cua-status"><span>Left</span><span>Right</span></div><div class="cua-client">…</div><div class="cua-infoarea"><span>Contextual cue</span></div>` |
| `.cua-notebook` | `<div class="cua-notebook"><div class="cua-notebook__spine"></div><div class="cua-notebook__sheet"><section class="cua-notebook__page" role="tabpanel"><h2 class="cua-notebook__heading">Title</h2>…</section><footer class="cua-notebook__footer"><span class="cua-notebook__section-note">Section</span><div class="cua-notebook__pager"><span>Page 1 of 4</span><div class="cua-notebook__arrows"><button class="cua-notebook__arrow">◀</button><button class="cua-notebook__arrow">▶</button></div></div></footer></div><div class="cua-notebook__tabs" role="tablist"><button class="cua-notebook__tab" role="tab" aria-selected="true">Overview</button></div></div>` |
| `.cua-btnrow`, `.cua-btn` | `<div class="cua-btnrow"><button class="cua-btn cua-btn--default">OK</button><button class="cua-btn">Cancel</button></div>` (left-aligned by default; add `.cua-btnrow--end` for right alignment) |
| `.cua-form`, `.cua-field`, `.cua-error` | `<form class="cua-form"><p class="cua-req-legend"><span class="cua-req">*</span> Required field</p><div class="cua-field-row"><label class="cua-label" for="f">Email <span class="cua-req">*</span></label><div class="cua-control-col"><input id="f" class="cua-field cua-field--on-page" required aria-invalid="true" aria-describedby="f-err"><p id="f-err" class="cua-error" role="alert">! Message</p></div></div></form>` |
| `.cua-spin`, `.cua-combo` | `<div class="cua-spin"><input type="number" class="cua-field cua-spin__input"><div class="cua-spin__btns"><button class="cua-spin__btn">▲</button><button class="cua-spin__btn">▼</button></div></div>` / `<div class="cua-combo"><select class="cua-combo__select">…</select><span class="cua-combo__btn"></span></div>` |
| `.cua-optgroup`, `.cua-radio`, `.cua-check` | `<fieldset class="cua-optgroup"><legend class="cua-optgroup__legend">Scope</legend><div class="cua-optgroup__list"><label class="cua-radio"><input type="radio" name="s"><span>Option</span></label></div></fieldset>` |
| `.cua-valueset`, `.cua-slider` | `<div class="cua-valueset"><button class="cua-valueset__cell" aria-pressed="true"><span class="cua-valueset__code">CODE</span><span>Label</span></button></div>` / `<div class="cua-slider"><div class="cua-slider__bar"><input type="range" class="cua-slider__input">…</div><div class="cua-slider__ticks"><span>Min</span><span>Max</span></div></div>` |
| `.cua-viewbar`, `.cua-scrollpane`, `.cua-details`, `.cua-details__num` | `<div class="cua-viewbar">…</div><div class="cua-scrollpane"><table class="cua-details"><thead><tr><th>Name</th><th>Fee</th></tr></thead><tbody><tr class="cua-details__row is-selected"><td>Item</td><td class="cua-details__num">$4,800</td></tr></tbody></table></div>` |
| `.cua-tree`, `.cua-iconview` | `<ul class="cua-tree"><li class="cua-tree__branch"><button class="cua-tree__toggle" aria-expanded="true"><span class="cua-tree__box">-</span><span>Folder</span></button><ul class="cua-tree__children"><li class="cua-tree__leaf">Report.rpt</li></ul></li></ul>` / `<div class="cua-iconview"><button class="cua-icon">…</button></div>` |
| `.cua-dialog`, `.cua-msgicon` | `<dialog class="cua-dialog"><div class="cua-window__inner"><header class="cua-titlebar">…</header><div class="cua-dialog__body"><span class="cua-msgicon cua-msgicon--info">i</span><p class="cua-dialog__text">…</p></div><form method="dialog" class="cua-dialog__actions"><div class="cua-btnrow"><button class="cua-btn cua-btn--default">OK</button></div></form></div></dialog>` |
| `.cua-btn.is-pressed` | `<button class="cua-btn is-pressed">Details</button>` (sunken bevel drawn statically, for docs) |
| `.cua-menu__arrow` | `<button class="cua-menu__item" aria-haspopup="menu"><span>Sort</span><span class="cua-menu__arrow" aria-hidden="true"></span></button>` (cascade indicator) |
| mixed / disabled choice | `<label class="cua-check"><input type="checkbox" aria-checked="mixed"><span>All files</span></label>` (shaded square; `.indeterminate` works too) · a `disabled` input dims its `.cua-check` / `.cua-radio` label |
| `.cua-listbox`, `__opt` | `<ul class="cua-listbox" role="listbox"><li class="cua-listbox__opt" role="option" aria-selected="true">Annual</li></ul>` (after a `.cua-combo` it draws the open drop-down list) |
| `.cua-progress`, `__fill` | `<div class="cua-progress" role="progressbar" aria-valuenow="60" aria-valuemin="0" aria-valuemax="100" style="--cua-progress: 60%"><span class="cua-progress__fill"></span></div>` |

### Content patterns

- **(a) Key–value rows:** `<dl class="cua-kv"><div class="cua-kv__row"><dt class="cua-kv__key">Office hours</dt><dd class="cua-kv__val">Mon–Fri, 08:30–17:30 ET</dd></div></dl>`
- **(b) Price list:** `<ul class="cua-pricelist"><li class="cua-pricelist__item"><div class="cua-pricelist__head"><span class="cua-pricelist__name">Annual Valuation</span><span class="cua-pricelist__price">$4,800</span></div><p class="cua-pricelist__desc">…</p></li></ul>` (prices stay at body size `14px`, bold monospace — never caption size).
- **(c) Hero / site header:** `<header class="cua-hero"><div><p class="cua-hero__eyebrow">…</p><h1 class="cua-hero__title">…</h1><p class="cua-hero__lead">…</p></div><aside class="cua-hero__facts"><h2 class="cua-hero__facts-title">Practice Desk</h2>…</aside></header>` (2-column on desktop; stacks vertically below `760px` with side facts immediately following the headline before other sections).
- **(d) Address / contact block:** `<address class="cua-address"><strong class="cua-address__line">Firm Name</strong>…<a href="tel:+19145550148">+1 (914) 555-0148</a> · <a href="mailto:desk@example.org">desk@example.org</a></address>` (placed in the Contact notebook section and mirrored in `.cua-footer`; visible text is the full selectable phone/email).
- **(e) Required fields & validation errors:** `.cua-req-legend` (`* Required field`), `.cua-req` marker + native `required`, plus `aria-invalid="true"` and `aria-describedby` pointing to `<p class="cua-error" role="alert">` styled with a red left accent bar and `!` prefix.
- **(f) Option groups:** `.cua-optgroup` enforces `margin-bottom: var(--cua-space-group)` (`16px`, never zero) between checkbox/radio groups and subsequent fields.
- **Footer:** `.cua-footer` sits below the primary window as a compact beveled grey status strip carrying copyright and direct contact links.

## Voice & copy

- **Capitalization (scoped):**
  - *Window titles & page headings:* Title Case using `Object Name - View Name` format (`Monarch Actuarial & Ledger Systems - Fee Schedule`, CUA p. 510–511).
  - *UI choices (push buttons, check boxes, radio buttons, menu items):* **Sentence case** — capitalize only the first word plus proper nouns and acronyms (`Submit inquiry`, `Print summary…`, `Annual actuarial valuation`, CUA pp. 217, 401).
  - *Sentences & messages:* Normal sentence case with crisp punctuation.
- **Ellipsis rule (scoped):** Append `…` **only** to routing commands (menu choices or push buttons) that open a secondary window or collect additional input before executing (`Request consultation…`, `Print summary…`, CUA p. 402). Never put an ellipsis on immediate actions (`Reset`, `OK`) or plain navigation links.
- **Message wording:** Classify messages by user action, not severity — Information (`i`, acknowledge with `OK`), Warning (`!`, `Continue` / `Cancel`), Action (`?`, specific recovery verb like `Change number` / `Don't change`). Avoid blaming the user ("no user errors" principle, p. 24).
- **Web additions:** Hover highlights on links/buttons and visible `*` required legends are modern web additions; keep hover effects strictly flat (`--cua-surface-hi` or navy invert) with zero motion.

## Interaction principles

- **Place the user in control:** Prefer user-driven direct navigation (notebook tabs, container views) over rigid modal wizards (p. 24).
- **Object-oriented views:** Present the same underlying information in multiple views (Details, Tree, Icons) rather than forcing one layout (pp. 45–53).
- **Group related properties into a Notebook:** When controls span several topics, bind them into tabbed divider pages instead of chaining nested dialogs; never nest a notebook inside a notebook (pp. 363–364, 501).
- **Keep window actions stationary and predictable:** Window-level push buttons stay fixed and left-aligned at the bottom, with the default button framed in a thick dark ring (pp. 402, 500).
- **Make state unmistakable with CUA emphasis:** Show in-use emphasis (diagonal hatching), selected-state emphasis (navy invert), and unavailable-state emphasis (dimmed controls) simultaneously without ambiguity (p. 199).
- **Support keyboard parity everywhere:** Pair visible underlined mnemonics and logical tab order with every mouse action (pp. 28, 344).
- **Inform continuously without interrupting:** Use the Status Area and bottom Information Area for routine feedback; reserve modal Message Windows for decisions or blocking conditions (pp. 86, 183).

## Adapting to a modern website

- **Responsive:** Below `760px`, `.cua-hero` stacks headline → side facts → notebook; the CUA Notebook converts its right-side divider tabs into a horizontal tab strip above the sheet so nothing overflows at `390px`, and form rows stack labels above `100%`-width inputs.
- **Accessibility:** `#000000` on `#ffffff` (21:1), `#000000` on `#cccccc` (12.6:1), and `#ffffff` on `#000080` (16.0:1) all clear WCAG AAA. Use native `<button>`, `<fieldset>`, `<dialog>`, `<address>`, and ARIA tab roles (`role="tablist"`, `aria-selected`, `aria-controls`). Respect `prefers-reduced-motion: reduce`.
- **Scope of application:** Works equally well as a full-site Workplace Shell experience for financial, actuarial, legal, or archival sites, or selectively via the CUA Notebook and Details table components inside a cleaner editorial layout.

## Common mistakes

| Mistake | Fix |
|---|---|
| Right-aligning dialog/window buttons like macOS | CUA '91 **left-aligns** window push buttons at the bottom (`OK` / `Cancel` / `Help`, p. 402) |
| Using Title Case on checkboxes, radios, and buttons | CUA specifies **Sentence case** on control labels and menu choices; reserve Title Case for window titles |
| Putting an ellipsis on every button or link | Use `…` only on commands that open a secondary window or require additional input |
| Turning the CUA Notebook into flat modern pills | Keep the dark spiral spine, fanned right/bottom paper edges, protruding divider tabs, and `Page N of M [◀][▶]` controls |
| Using `border-radius` or soft blurred shadows | CUA '91 uses sharp `0px` corners and crisp 1px light/shadow bevels |
| Putting `100vh` / `min-height: 100vh` on `body` or wrappers | Let content determine height; never use `vh`/`dvh`/`svh` units |

## Legal

Paraphrase all guidelines; do not reproduce passages verbatim or reuse IBM trademarks, OS/2 logos, Workplace Shell icons, or proprietary bitmap fonts. IBM Plex Sans and IBM Plex Mono are freely licensed under the SIL Open Font License. Describe interfaces built with this skill as "inspired by IBM Common User Access (1993)" and never imply affiliation with or endorsement by IBM.
