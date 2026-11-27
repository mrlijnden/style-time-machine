---
name: ui-style-java-metal
description: Use when styling, theming or branding a website/app to look like Java Look and Feel "Metal" (Sun Microsystems Swing, 1999) — e.g. "Java Metal style", "Swing DefaultMetalTheme", "flush 3D UI", "periwinkle steel grey GUI", "1999 Java desktop app look".
---

# Java Look and Feel "Metal" (Sun Microsystems, 1999)

## Overview

Java Metal (`DefaultMetalTheme`, introduced with Swing / Java 2 SDK in 1999) is Sun Microsystems' platform-independent desktop aesthetic engineered to sit calmly across Windows, Mac, and Unix workstations. It is instantly recognizable for three hallmarks: **Flush 3D borders** (crisp `1px #666666` dark outlines paired with `1px #ffffff` highlights instead of heavy beveled drop shadows), the **4×4 Metal bump drag texture** on active title bars, scroll thumbs, split dividers, and toolbar grips, and its disciplined **8-color steel-and-periwinkle palette** (`#cccccc` canvas, `#ccccff` active chrome, `#9999cc` selections, `#666699` borders and labels) plus **45° diagonal-cut left tab corners**. Source: [Java Look and Feel Design Guidelines (1999) on aresluna.org](https://aresluna.org/ui-style-guides/Java/Java%20Look%20and%20Feel%20Design%20Guidelines%20(1999)/products/jlf/ed1/dg/index.htm).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/java-metal/`) so filenames never collide with other style skills. `tokens.css` imports **Noto Sans** (400/700) and **IBM Plex Mono** (400/600) from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Add `class="jmetal"` to `<body>`. `tokens.css` sets `color-scheme: light` and defaults to **Steel (`DefaultMetalTheme`)**; optionally set `data-theme="emerald"` (Chapter 4, Figure 25 Green Theme) or `data-theme="high-contrast"` (Figure 26) on `<html>`.
4. **Read `example.html` for markup patterns before building.** It demonstrates a full `JFrame` desktop workbench with `JMenuBar`, bumped `JToolBar`, `JSplitPane`, `JTree`, diagonal-cut `JTabbedPane`, bumped scrollbars & sliders, `JTable`, `JInternalFrame`, `JOptionPane` dialogs, and all six required content patterns.

## Quick reference

| Token | Value | Source / Note |
|---|---|---|
| Primary 1 / 2 / 3 | `#666699` / `#9999cc` / `#ccccff` | Stated (Ch. 4, Table 2) |
| Secondary 1 / 2 / 3 | `#666666` / `#999999` / `#cccccc` | Stated (Ch. 4, Table 2) |
| Black / White | `#000000` / `#ffffff` | Stated (Ch. 4, Table 2) |
| Label / Link ink | `#44446e` / `#333366` | Adapted for WCAG AA on `#cccccc` (`#333366` from 1999 HTML guide) |
| Fonts | Noto Sans (UI) + IBM Plex Mono (numeric/data) | Web substitute for `Dialog` (12pt bold/plain, 10pt small) |
| Flush 3D border | `1px solid #666666`, `inset 1px 1px 0 #fff, 1px 1px 0 #fff` | Stated & observed (Ch. 1 Fig. 1) |
| Drag texture | 4×4 diagonal highlight/shadow pixel bump lattice | Observed (Ch. 1 Fig. 2, Ch. 7 Fig. 64/70) |
| Spacing grid | `2px` toolbar, `5px` intra-group, `11px` inter-group, `12px` margin, `17px` above buttons | Stated (Ch. 4, 8, 9, 10) |
| Radius | `0px` (45° beveled top-left corner on tabs only) | Observed (Ch. 7 Fig. 65) |

## Typography

- **Original:** Java's logical `Dialog` sans-serif typeface in four theme styles (Ch. 4, Table 3): **Control** `12pt bold` (buttons, checkboxes, radios, menus, tabs, window titles), **System** `12pt plain` (trees, tooltips), **User** `12pt plain` (text fields, tables), and **Small** `10pt plain` (menu keyboard shortcuts, slider ticks, tooltips).
- **Web substitute:** **Noto Sans** (`400`, `700`, OFL) captures the crisp, sturdy bold-control weight of Swing 1.2; **IBM Plex Mono** (`400`, `600`, OFL) handles numeric columns, prices, slider readouts, and technical metadata. Never embed proprietary fonts.
- **Role sizes:** Hero `<h1>` `20px` bold; pane `<h2>` `15px` bold; controls/labels/menus/titles `13px` bold; body/inputs/table cells/prices `14px` regular; small/shortcuts/tooltips `12px` regular.

## Colour

Metal restricts the entire interface to **eight colors** (Ch. 4, Table 2) arranged dark-to-light in two triads plus black and white:

| Role | Token | Value | Usage |
|---|---|---|---|
| Primary 1 | `--jmetal-primary-1` | `#666699` | Active frame borders, selected shadows, bump shadow dots, focus borders |
| Primary 2 | `--jmetal-primary-2` | `#9999cc` | Selected menus, active scroll thumb, progress fill, button focus halo |
| Primary 3 | `--jmetal-primary-3` | `#ccccff` | Active title bar, selected text/table/tree rows, tooltips |
| Secondary 1 | `--jmetal-secondary-1` | `#666666` | Flush 3D dark edge on buttons, fields, tabs, scrollbars |
| Secondary 2 | `--jmetal-secondary-2` | `#999999` | Inactive frames, pressed button face, unselected tabs, disabled text |
| Secondary 3 | `--jmetal-secondary-3` | `#cccccc` | Main canvas/control face, inactive title bars, noneditable fields |
| Ink / Highlights | `--jmetal-black` / `--jmetal-white` | `#000000` / `#ffffff` | Control & user text (`#000`); Flush 3D highlights & editable panes (`#fff`) |

- **How Flush 3D works:** Every raised control sits visually *level* with the `#cccccc` surface rather than floating above it. Draw a `1px solid #666666` rectangle, then pair it with a `1px #ffffff` highlight shifted `+1px` down and right (`inset 1px 1px 0 #ffffff, 1px 1px 0 #ffffff`). Never add blurred CSS drop shadows.
- **WCAG AA label adaptation:** Raw `#666699` on `#cccccc` is `3.33:1`; keep `#666699` for borders, icons, and bumps, and use `--jmetal-ink-label: #44446e` (`5.69:1`) for readable steel-lavender labels and menu shortcuts on `#cccccc`.

## Layout & spacing

The 1999 guide enforces a strict **6px rhythm minus 1px** wherever a Flush 3D white right/bottom border sits between active controls (Ch. 4, Fig. 27):

- **Margins:** `12px` at top and left pane edges; `11px` at bottom and right edges (visually equal to `12px` once the white border is counted).
- **Related controls:** `5px` between buttons in a command row, stacked checkboxes, or radio buttons; `2px` between toolbar buttons (`0px` with rollover borders).
- **Component groups:** `11px` between option groups (checkboxes vs. radios), toolbar button groups, and form rows; `12px` between a label and its control.
- **Dialog button row:** `17px` vertical separation above the bottom command button row; right-align the row with equal-width buttons (`12px` horizontal padding inside the widest button), default button leftmost, Help rightmost.
- **Titled borders:** Use sparingly (never nest them); `12px` outer/top/left padding and `11px` bottom/inter-group spacing (Fig. 31).

## Components

| Component | Look | States | Classes |
|---|---|---|---|
| Window / Panel | 3px active `#666699`/`#9999cc` frame (`JFrame` / `JInternalFrame`); inactive uses `#666666`/`#999999`; optional titled border | active / inactive | `.jmetal-frame`, `__body`, `.jmetal-iframe`, `--inactive`, `__body`, `.jmetal-panel`, `--inset`, `.jmetal-fieldset` |
| Title bar | `#ccccff` strip, 16px icon, bold title, **Metal bump drag area**, minimize/maximize/close glyphs | active / inactive / palette | `.jmetal-titlebar`, `--inactive`, `--palette`, `__icon`, `__title`, `__bumps`, `__controls`, `.jmetal-winbtn` |
| Menu bar & Menu | Single-line `#cccccc` bar; `#666699`-bordered popup, `#9999cc` active bar, right-aligned shortcuts, Flush 3D separators | open (`aria-expanded`), hover, disabled | `.jmetal-menubar`, `.jmetal-menu-wrap`, `.jmetal-menu-trigger`, `.jmetal-mnemonic`, `.jmetal-menu`, `__item`, `__accel`, `__sep` |
| Toolbar | Below menu bar; left bumped drag grip, `2px` button gap, `11px` group gap | pressed (`aria-pressed`), rollover, disabled | `.jmetal-toolbar`, `__grip`, `__group`, `.jmetal-toolbtn`, `--toggle`, `--rollover` |
| Button | Flush 3D `#cccccc` rectangle, bold centered text; default has heavy double border | hover, pressed (`#999999`), focus (`#666699`/`#9999cc` inner rect), disabled | `.jmetal-btn`, `--default`, `--toggle`, `.jmetal-btn-row`, `--start`, `--compact` |
| Text field | Inset white box (`input[type=text\|email\|tel\|number\|password\|search\|url\|date\|time\|datetime-local]`, `textarea`); `#cccccc` when readonly | focus, readonly, `aria-invalid`, disabled | `.jmetal-input`, `--readonly`, `.jmetal-form-grid`, `.jmetal-field-row`, `.jmetal-label`, `--inactive`, `.jmetal-field-ctrl` |
| Checkbox / Radio | `14px` Flush 3D square (black check) or circle (black dot); bold label right | checked, focus, disabled | `.jmetal-check`, `.jmetal-radio`, `.jmetal-option-group` |
| Combo box | Noneditable: gray Flush 3D `<select>` + `▼`; Editable: white input + Flush 3D `[▼]` button | focus, `aria-invalid`, disabled | `.jmetal-select`, `.jmetal-combobox`, `__btn` |
| Slider & Progress | Recessed 6px channel + bumped pentagonal shield thumb + ticks; `#9999cc` fill bar | focus, filling | `.jmetal-slider-wrap`, `.jmetal-slider`, `__ticks`, `.jmetal-progress`, `__bar`, `__text` |
| Tabs | **45° diagonal-cut top-left corners**; selected `#cccccc` joins pane; inactive `#999999` | `aria-selected`, hover, focus | `.jmetal-tabs`, `.jmetal-tablist`, `.jmetal-tab`, `.jmetal-tabpanel` |
| Split & Scrollbar | `10px` bumped divider with `◀`/`▶` zoom arrows; `16px` bumped periwinkle thumb + square arrows | collapsed / expanded | `.jmetal-split`, `__pane`, `--nav`, `__divider`, `__zoom`, `.jmetal-scrollpane`, `__view`, `.jmetal-scrollbar`, `__arrow`, `__track`, `__thumb` |
| Tree, List, Table | White pane, dotted tree lines + `+/-` turners; `#ccccff` row selection, bold sorted `<th>`, `#666699` focused cell | expanded, selected, focused | `.jmetal-tree`, `__node`, `__row`, `__turner`, `__branch`, `.jmetal-list`, `__item`, `.jmetal-table-wrap`, `.jmetal-table` |
| Dialog / Alert | `<dialog>` in Metal frame; Info/Warning/Error/Question faceted icon, bold heading + sentence body | modal (`showModal`) | `.jmetal-dialog`, `__body`, `.jmetal-alert`, `__icon`, `__heading`, `__msg` |
| Icon / Tooltip / Mobile Nav | 16px Flush-3D `#ccccff`/`#666699` line icons; `#ccccff` tooltip; horizontal Flush 3D mobile strip | `aria-current` | `.jmetal-icon`, `.jmetal-tooltip`, `.jmetal-mobilenav`, `__link`, `.jmetal-footer`, `.jmetal-statusbar`, `__cell` |

**Title-bar / heading semantics rule:** Keep top-level application window title bars as non-heading chrome (`<span class="jmetal-titlebar__title">`) and place the single page `<h1>` in `.jmetal-hero__title`. Use `<h2>`/`<h3>` for pane sections and internal frames whose title introduces a distinct content region.

### Markup cheatsheet (public API)

Every prefixed class used in `example.html` (unprefixed `page-*` classes in `example.html` are page-layout helpers only):

| Class | Minimal markup |
|---|---|
| `.jmetal`, `.jmetal-desktop` | `<body class="jmetal"><div class="jmetal-desktop">…</div></body>` |
| `.jmetal-frame`, `.jmetal-titlebar` | `<div class="jmetal-frame"><div class="jmetal-titlebar"><span class="jmetal-titlebar__icon">…</span><span class="jmetal-titlebar__title">App</span><span class="jmetal-titlebar__bumps"></span><span class="jmetal-titlebar__controls"><button class="jmetal-winbtn">…</button></span></div><div class="jmetal-frame__body">…</div></div>` |
| `.jmetal-iframe` | `<section class="jmetal-iframe jmetal-iframe--inactive"><div class="jmetal-titlebar jmetal-titlebar--inactive"><h2 class="jmetal-titlebar__title">Status</h2><span class="jmetal-titlebar__bumps"></span></div><div class="jmetal-iframe__body">…</div></section>` |
| `.jmetal-menubar`, `.jmetal-menu` | `<nav class="jmetal-menubar"><div class="jmetal-menu-wrap"><button class="jmetal-menu-trigger" aria-expanded="false"><span class="jmetal-mnemonic">L</span>ab</button><ul class="jmetal-menu" role="menu" hidden><li><button class="jmetal-menu__item"><span>New...</span><span class="jmetal-menu__accel">Ctrl-N</span></button></li><li class="jmetal-menu__sep"></li></ul></div></nav>` |
| `.jmetal-menu__item.is-highlighted`, `.jmetal-menu__arrow` | `<li><button class="jmetal-menu__item is-highlighted" aria-haspopup="true"><span>Recent Files</span><span class="jmetal-menu__arrow" aria-hidden="true"></span></button></li>` (static armed row; cascade arrow) |
| `.jmetal-scrollpane--native` | `<div class="jmetal-scrollpane jmetal-scrollpane--native"><div class="jmetal-scrollpane__view" tabindex="0">…</div></div>` (single column; the view's own bumped WebKit scrollbar does the scrolling) |
| `.jmetal-btn.is-pressed` | `<button class="jmetal-btn is-pressed">Apply</button>` (static pressed face, same as `:active`) |
| `.jmetal-mobilenav` | `<nav class="jmetal-mobilenav"><a href="#s" class="jmetal-mobilenav__link" aria-current="true">Catalog</a></nav>` |
| `.jmetal-toolbar`, `.jmetal-toolbtn` | `<div class="jmetal-toolbar"><span class="jmetal-toolbar__grip"></span><div class="jmetal-toolbar__group"><button class="jmetal-toolbtn jmetal-toolbtn--toggle" aria-pressed="true">Steel</button></div></div>` |
| `.jmetal-split`, `.jmetal-scrollpane` | `<div class="jmetal-split"><aside class="jmetal-split__pane jmetal-split__pane--nav"><div class="jmetal-scrollpane"><div class="jmetal-scrollpane__view">…</div><div class="jmetal-scrollbar"><button class="jmetal-scrollbar__arrow">▲</button><div class="jmetal-scrollbar__track"><div class="jmetal-scrollbar__thumb"></div></div><button class="jmetal-scrollbar__arrow">▼</button></div></div></aside><div class="jmetal-split__divider"><button class="jmetal-split__zoom">◀</button></div><main class="jmetal-split__pane">…</main></div>` |
| `.jmetal-tabs`, `.jmetal-tab` | `<div class="jmetal-tabs"><div class="jmetal-tablist" role="tablist"><button class="jmetal-tab" role="tab" aria-selected="true">Catalog</button></div><section class="jmetal-tabpanel" role="tabpanel">…</section></div>` |
| `.jmetal-btn`, `.jmetal-btn-row` | `<div class="jmetal-btn-row"><button class="jmetal-btn jmetal-btn--default">Submit</button><button class="jmetal-btn">Cancel</button></div>` (right-aligned; add `--start` for left, `--compact` for tighter top gap) |
| `.jmetal-panel`, `.jmetal-fieldset` | `<div class="jmetal-panel">…</div>` / `<fieldset class="jmetal-fieldset"><legend>Thermal</legend>…</fieldset>` |
| `.jmetal-input`, `.jmetal-select`, `.jmetal-combobox` | `<div class="jmetal-field-row"><label class="jmetal-label">Name:</label><div class="jmetal-field-ctrl"><input class="jmetal-input" type="text"></div></div>` / `<select class="jmetal-select">…</select>` / `<div class="jmetal-combobox"><input class="jmetal-input"><button class="jmetal-combobox__btn">▼</button></div>` |
| `.jmetal-slider`, `.jmetal-progress` | `<div class="jmetal-slider-wrap"><input type="range" class="jmetal-slider"><div class="jmetal-slider__ticks"><span>0</span><span>100</span></div></div>` / `<div class="jmetal-progress"><div class="jmetal-progress__bar" style="width:74%"></div><span class="jmetal-progress__text">74%</span></div>` |
| `.jmetal-tree`, `.jmetal-list`, `.jmetal-table` | `<ul class="jmetal-tree"><li class="jmetal-tree__node"><button class="jmetal-tree__row"><span class="jmetal-tree__turner">-</span><span>Root</span></button><ul class="jmetal-tree__branch">…</ul></li></ul>` / `<ul class="jmetal-list"><li><button class="jmetal-list__item" aria-selected="true">…</button></li></ul>` / `<div class="jmetal-table-wrap"><table class="jmetal-table">…</table></div>` |
| `.jmetal-dialog`, `.jmetal-alert` | `<dialog class="jmetal-dialog"><div class="jmetal-titlebar"><span class="jmetal-titlebar__title">App: Warning</span><span class="jmetal-titlebar__bumps"></span></div><div class="jmetal-dialog__body"><div class="jmetal-alert"><span class="jmetal-alert__icon">…</span><div><p class="jmetal-alert__heading">Heading</p><p class="jmetal-alert__msg">Message.</p></div></div><form method="dialog" class="jmetal-btn-row">…</form></div></dialog>` |
| `.jmetal-footer`, `.jmetal-statusbar` | `<footer class="jmetal-footer"><div class="jmetal-statusbar"><span class="jmetal-statusbar__cell">Ready</span></div></footer>` |
| **(a) Key–value rows** `.jmetal-kv` | `<dl class="jmetal-kv"><div class="jmetal-kv__row"><dt class="jmetal-kv__key">Tue–Fri:</dt><dd class="jmetal-kv__val">08:30–17:30</dd></div></dl>` |
| **(b) Price list** `.jmetal-pricelist` | `<ul class="jmetal-pricelist"><li class="jmetal-pricelist__item"><div class="jmetal-pricelist__info"><span class="jmetal-pricelist__name">Item</span><span class="jmetal-pricelist__desc">Details.</span></div><span class="jmetal-pricelist__price">$148.00</span></li></ul>` (prices strictly body-size) |
| **(c) Hero + side facts** `.jmetal-hero` | `<header class="jmetal-hero"><div class="jmetal-hero__main"><p class="jmetal-hero__eyebrow">ID</p><h1 class="jmetal-hero__title">Name</h1><p class="jmetal-hero__lead">Summary.</p></div><div class="jmetal-hero__facts"><h2 class="jmetal-hero__facts-title">Hours</h2>…</div></header>` (stacks facts directly under lead before tabs on mobile) |
| **(d) Address** `.jmetal-address` | `<address class="jmetal-address"><span class="jmetal-address__name">Studio</span><a class="jmetal-address__link" href="tel:+14085550194">+1 (408) 555-0194</a><a class="jmetal-address__link" href="mailto:bench@example.org">bench@example.org</a></address>` |
| **(e) Required & errors** `.jmetal-error` | `<p class="jmetal-required-legend">Required <span class="jmetal-req">*</span></p><input class="jmetal-input" required aria-invalid="true" aria-describedby="e1"><p id="e1" class="jmetal-error">Enter a valid value.</p>` |
| **(f) Option groups** `.jmetal-option-group` | `<div class="jmetal-option-group" role="group"><label class="jmetal-check"><input type="checkbox"><span>Option</span></label></div>` (enforces `5px` intra-group and `11px` post-group gap) |

Footers in Java Metal take the form of a recessed **status bar** (`.jmetal-footer` + `.jmetal-statusbar__cell`) displaying current selection feedback and theme state on a single crisp band.

## Voice & copy

- **Capitalization scope:** Use **Headline Capitalization** for UI labels (with trailing colons: `Target Delivery Date:`), command buttons (`Submit Request`), tabs (`Glassware & Pricing`), menu items, and window titles (`App Name: Dialog Title`). Use **Sentence Capitalization** for full-sentence page prose, alert body messages, validation errors, and status bar updates.
- **Ellipsis (`...`) scope:** Append `...` **only** to menu items or command buttons that require a dialog to finish specifying the command (`Save As...`, `Commission Glassware...`). Omit ellipses on in-page links, navigation tabs, and commands whose entire effect is opening a viewer (`Preferences`, `Info`).
- **Button & menu terminology:** Prefer explicit action verbs (`Submit Request`, `Discard`, `Close`) over vague `OK`. Use `Exit` rather than `Quit` in the first menu. Keep the Help button rightmost and omit mnemonics on the default button and `Cancel`.
- **Alert wording:** Open with a short bold heading question or diagnosis, then state the cause and consequence in plain sentence-case prose on the next line.

## Interaction principles

- **Visual restraint via Flush 3D:** Keep controls visually flush with the `#cccccc` workspace so content inside white document panes commands attention.
- **Tactile drag affordances:** Reserve the 4×4 Metal bump pattern strictly for draggable surfaces (title bars, scroll thumbs, split dividers, toolbar grips, slider thumbs) so users recognize manipulation handles instantly.
- **Keyboard parity & mnemonics:** Provide logical reading-order Tab traversal, Enter activation for the default button, Escape dismissal for dialogs, and underlined mnemonics for non-default actions.
- **Safe defaults:** Never mark a destructive command (`Discard`, `Replace`, `Delete`) as the default button; leave the safe or non-destructive choice as default (or omit a default button).
- **Sticky, transparent menus:** Keep posted menus open until clicked or escaped; dim temporarily unavailable items (`#999999`) rather than hiding them, and omit permanently inapplicable ones.
- **Immediate progress feedback:** Display a progress bar or status message whenever an operation exceeds two seconds, and let users cancel or stop long tasks clearly.

## Adapting to a modern website

- **Responsive behavior:** Below `780px`, collapse the `JSplitPane` explorer sidebar in favor of `.jmetal-mobilenav`, stack `.jmetal-hero` so side facts appear immediately after the lead before tabs, stack form labels above inputs, and raise touch targets to `36px` minimum height.
- **Web additions bounded:** Hover states (absent on 1999 buttons except rollover toolbar buttons) stay subtle (`#d5d5dc` button tint; `#9999cc` menu selection). Inline validation errors replace Swing's system beep with accessible `aria-invalid` + `aria-describedby` red-octagon callouts.
- **Accessibility:** `#000000` on `#cccccc` (`13.1:1`), `#ccccff` (`13.7:1`), and `#ffffff` (`21:1`) exceeds AAA; `--jmetal-ink-label: #44446e` ensures labels pass AA (`5.69:1`). Use native `<button>`, `<dialog>`, `<address>`, `<select>`, and respect `prefers-reduced-motion`.
- **Whole site vs. accents:** Full desktop framing works best for tools, labs, archives, and portfolios; content-heavy sites can borrow just the Flush 3D panels, diagonal-cut tabs, and steel-periwinkle palette.

## Common mistakes

| Mistake | Fix |
|---|---|
| Adding Win95-style heavy 2px bevels or blurred CSS drop shadows | Use **Flush 3D** (`1px #666666` + `1px #ffffff` top-left/bottom-right highlight) with zero blur |
| Using square rectangles for `JTabbedPane` tabs | Cut the **45° diagonal top-left corner**; active tab `#cccccc` merges into the pane, inactive tabs are `#999999` |
| Omitting the Metal bump texture | Apply the 4×4 diagonal dot lattice to active title bars, scroll thumbs, toolbar grips, split dividers, and slider thumbs |
| Using `#666699` for small body text on `#cccccc` | Use `#000000` for body/control text and `#44446e` (5.69:1) for steel-lavender form labels |
| Making a destructive button (`Delete`, `Discard`) the default | Give `.jmetal-btn--default` only to safe primary actions; place it leftmost in the right-aligned button row |
| Zeroing margins after checkbox/radio groups | Preserve the documented `5px` intra-group and `11px` post-group gap via `.jmetal-option-group` |

## Legal

Paraphrase all guidelines in your own words; never copy Sun/Addison-Wesley prose or ship Sun/Oracle logos, Duke artwork, or proprietary fonts. **Noto Sans** and **IBM Plex Mono** are freely licensed under the SIL Open Font License. Describe work as "inspired by the Java Look and Feel 'Metal' (1999)" without implying affiliation with Sun Microsystems or Oracle.
