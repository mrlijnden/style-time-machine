---
name: ui-style-decwindows-xui
description: Use when styling, theming or branding a website/app to look like DECwindows XUI (Digital Equipment Corporation, VMS/ULTRIX X11, 1988) — e.g. "DECwindows XUI style", "1988 VAXstation GUI", "XUI workstation look", "monochrome X11 window manager", "retro DEC VMS interface".
---

# DECwindows XUI (DEC, 1988)

## Overview

DECwindows XUI (X User Interface) is Digital Equipment Corporation's pioneering 1988 X11 workstation GUI for VMS and ULTRIX systems, predating OSF/Motif. Its unmistakable look pairs a **50% stippled X11 root workspace** with **razor-sharp 1-bit monochrome windows** (`#FFFFFF` surfaces, `#000000` 1px/2px frames), **solid-black active title bars** carrying square Shrink-to-Icon, Push-to-Back, and Resize buttons, **rectangular push buttons with 3px stepped black extruded shadows** (double-bordered when default), **filled-square toggle boxes**, **open-top underlined text fields**, and **narrow-rail scrollbars with pentagonal stepping arrows**.
Source: [XUI Style Guide (1988) on aresluna.org](https://aresluna.org/ui-style-guides/X%20User%20Interface/XUI%20Style%20Guide%20(1988)/index.html).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/decwindows-xui/`). `tokens.css` imports **IBM Plex Sans** and **IBM Plex Mono** from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="xui"` on `<body>` and wrap page windows inside `<div class="xui-workspace">`. Default is the authentic 1988 1-bit monochrome workstation palette (`color-scheme: light`); set `data-theme="color"` on `<html>` to switch to the optional VAXstation GPX cool slate-blue color variant (honoring Section 1.4.3's user-customizable colors).
4. **Read `example.html` before building.** It demonstrates a complete DECwindows XUI session with active/inactive windows, pull-down menus with flush-right `Help`, paned work area, XUI scrollbar + list box, control panel radio icons + scale, Icon Box switcher, Caution/Message dialogs, and all six content patterns.

Files: `tokens.css` (`--xui-*`), `components.css` (`.xui-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| Workspace root | 4px checkerboard stipple (`#BFBFBF` / `#FFFFFF`) | observed (X11 root) |
| Window surface / ink | `#FFFFFF` / `#000000` (color mode `#F7F9FA` / `#0F1C26`) | observed (Figs. 2-1 – 6-13) |
| Active title bar | `#000000` fill, `#FFFFFF` bold left-aligned text | observed (Fig. 2-2) |
| Inactive title bar | `#FFFFFF` fill, `#000000` bold text, `2px` bottom rule | observed (Fig. 2-2) |
| Push button | `0px` radius, `1px #000` + `3px` stepped black shadow | observed (Figs. 3-6, 5-4) |
| Default push button | Double rectangular outline (`1px` + `2px` gap + `1px`) | stated & observed (Sec. 5.4.1.1, Fig. 5-4) |
| Menu separator | `2px dotted #000000` horizontal line | stated & observed (Sec. 1.4.1, Fig. 4-1) |
| Text entry field | Open-top `1px` bottom underline + left baseline tick | observed (Figs. 5-2, 5-4, 6-13) |
| UI / Mono fonts | IBM Plex Sans (for Helvetica) + IBM Plex Mono (for Courier) | web substitute |

## Typography

- **Original:** **Helvetica Bold** for window titles, menu bar names, menu items, push buttons, option menus, and dialog labels; **Helvetica / New Century Schoolbook / Times** for work-area prose; **Courier / DEC Terminal** monospace for VMS file specifications, paths, and numeric readouts (observed in Figures 2-1, 4-5, 5-5, 6-10, 6-13).
- **Web substitutes:** **IBM Plex Sans** (400/500/600/700, SIL OFL) as the geometric-grotesque match for Helvetica, and **IBM Plex Mono** (400/600, SIL OFL) for monospace file paths, specs, and status readouts. Never embed proprietary system fonts.
- **Role sizes:**
  - Title bar & menu bar: `14px` bold (`--xui-text-m`, `700`), tight `1.2` line-height.
  - Hero / page `<h1>`: `clamp(22px, 3vw, 28px)` bold (`--xui-text-hero`).
  - Body prose, labels, price list prices, buttons: `14px` (`--xui-text-m`, `1.45` line-height); form inputs `16px` to prevent mobile browser zoom.
  - Secondary metadata, accelerators, status area: `12px–13px` (`--xui-text-xs` / `--xui-text-s`).

## Colour

| Role | 1988 Monochrome (default) | VAXstation Color (`data-theme="color"`) |
|---|---|---|
| Workspace stipple | `#BFBFBF` / `#FFFFFF` 50% checkerboard | `#537087` / `#68859C` slate-blue stipple |
| Window / control surface | `#FFFFFF` (`#F5F5F5` subtle hover/alt) | `#F7F9FA` (`#E6EDF2` alt) |
| Primary ink & borders | `#000000` | `#0F1C26` ink / `#172B3D` border |
| Active inversion (title, selection, pressed) | `#000000` bg / `#FFFFFF` text | `#1E4266` bg / `#FFFFFF` text |
| Disabled / dimmed | `#666666` (`opacity: 0.55–0.6`) | `#5A6C7A` |
| Validation error | `#B00000` text & border on `#FFF3F3` | `#B00000` text & border on `#FFF3F3` |

- **No bevels, no gradients, no Gaussian blur.** DECwindows XUI predates Motif's 3D chiseled bevels; depth comes exclusively from **solid 1px/2px frames**, **double-line borders**, **crisp 45° stepped pixel drop shadows**, and **solid color inversion**.
- Section 1.4.3 requires color to remain redundant — every state (active window, default button, checked toggle, selected row) must remain distinguishable in pure 1-bit monochrome.

## Layout & spacing

- **Window anatomy (Chapter 2):** Stack Title Bar (`28px`), Menu Bar (`28px`), and Work Area vertically inside a `2px solid` frame. Never pin a lone window to the extreme top-left corner; center windows horizontally with generous breathing room (`max-width: 1040px`, `20px` top/bottom margin, `14px` side padding).
- **Group with whitespace, not solid rules (Section 1.4.1 & 5.5):** Separate logical control sections with blank space (`12px–18px`). Use `2px dotted` horizontal lines only where dividers belong (inside menus, key–value rows, and price lists).
- **Control dimensions:** Push buttons `min-width: 84px`, `min-height: 30px` (`38px` on mobile), `12px` horizontal gap; Toggle & Radio indicators `14×14px`; Scrollbar strip `18px` wide; minimum slider height `10px` (stated, Section 3.2.3; adapted to `14px` on web).
- **Option groups:** Enforce a `16px` bottom margin (`--xui-group-gap`) between any group of checkboxes/radios and the next form control — never collapse to zero.

## Components

| Component | Look | States | Class(es) |
|---|---|---|---|
| Window & Panes | `2px` solid frame, optional horizontal double-line sash between panes | active / `.xui-window--inactive` / `.xui-window--shrunk` | `.xui-window`, `.xui-window__body`, `.xui-paned`, `.xui-pane`, `.xui-sash` |
| Title Bar | Active = solid `#000` fill + white left-aligned title; left Shrink-to-Icon, right Push-to-Back + Resize square buttons | active (inverted) / inactive (white + `2px` bottom rule) | `.xui-titlebar`, `__title`, `__actions`, `__btn` |
| Push Button | Sharp `0px` rectangle, `1px` border + `3px` stepped diagonal black shadow | hover = alt fill; pressed = full `#000` invert + 1px shift; default = **double rectangle**; disabled = dimmed | `.xui-btn`, `.xui-btn--default`, `.xui-buttons` (`--spread`, `--center`, `--end`) |
| Text Entry Field | Open-top `1px` bottom underline + left baseline tick; covers `text`, `email`, `tel`, `number`, `date`, `time`, `datetime-local`, `textarea` | focus = `2px` border + subtle tint; invalid = `[aria-invalid="true"]` red rule + inline error | `.xui-field`, `__label`, `__input`, `__hint`, `__error`, `.xui-req`, `.xui-legend` |
| Toggle Button | `14×14` crisp square; **checked = filled inner black square** (not a checkmark) | pressed = `2px` border; checked; disabled = dimmed | `.xui-toggle`, `.xui-option-group` |
| Radio Button | `14×14` crisp circle; selected = filled inner black dot | pressed = `2px` border; checked; disabled = dimmed | `.xui-radio`, `.xui-option-group` |
| Option Menu | Bold left label + `1px` bordered value box; label inverts on focus | focus-within inverts label; hover/focus border | `.xui-optionmenu`, `__label`, `__select` |
| Menu Bar + Menu | White strip, bold menu names left, **`Help` flush right**; menu has `2px` solid drop shadow + dotted separators + `■`/`●` marks + right-aligned `Alt/X` accelerators | open trigger = solid `#000`; hover item = `1px` black box; active = solid `#000`; disabled = dimmed | `.xui-menubar`, `__group`, `__help`, `__trigger`, `.xui-menu`, `__item`, `__mark`, `__accel`, `__sep` |
| Scrollbar & List Box | `18px` right strip with pentagonal hollow stepping arrows, `6px` inner scroll region, `10px` wider outline slider; list rows invert black when selected | arrow pressed = invert; `[aria-selected="true"]` = solid `#000` | `.xui-scrollpane`, `.xui-listbox`, `__item`, `.xui-scrollbar`, `__arrow`, `__region`, `__slider` |
| Control Panel & Radio Icons | Double-bordered subarea (`1px` + `2px` gap + `1px`) with abutting square icon tiles + XUI tick-marked Scale | `[aria-pressed="true"]` = solid `#000` invert with white inner inset | `.xui-panel`, `__title`, `.xui-radio-icons`, `.xui-radio-icon`, `.xui-scale` |
| Modal Dialog / Alert | `<dialog>` with double-line frame, **no title bar**, top-left solid black square badge (`!` Caution / `✳` Message) | modal `::backdrop` dim | `.xui-dialog`, `--modal`, `__inner`, `__head`, `__badge`, `__msg`, `__path`, `__sub` |
| Tabs (Mode Bar) | Adapted XUI control strip of abutting rectangular mode cells beneath the sash | `[aria-selected="true"]` = solid `#000` invert | `.xui-tabs`, `.xui-tab`, `.xui-tabpanel` |
| Data Table | `1px` framed table with solid `#000` inverted header row | row hover = subtle alt tint | `.xui-table-wrap`, `.xui-table` |
| Icon Box / Mobile Nav | Horizontal window strip with square icon tiles + bold labels (dimmed dotted icon when window is open; solid double-framed when shrunk) | `[aria-pressed="false"]` dimmed / `"true"` crisp | `.xui-iconbox`, `__grid`, `__item`, `__glyph` |
| Footer / Status Area | Monospace status strip along window bottom edge | — | `.xui-footer` |

### Heading & Title-Bar Semantics Rule

Window title bars are **workstation chrome, never page headings**: render title-bar text (`Lab_Console: MAYNARD_SIGNAL.DAT`) in `<span class="xui-titlebar__title">`. Place the page's sole `<h1>` inside the primary window's work area (`.xui-hero__title`), and use `<h2>`/`<h3>` inside work areas and secondary windows for document sections. `example.html` follows this rule strictly.

### Markup cheatsheet (public API)

All UI chrome uses `.xui-*` classes; `example.html` uses unprefixed classes only for page-level grid layout (noted in its `<style>` comment). `.xui-buttons` is left-aligned (`flex-start`) by default so `OK`/`Yes` sits left and `Cancel` sits right (use `--spread` for opposite edges, `--center` for Message dialogs, `--end` if right-aligned).

| Class | Minimal markup |
|---|---|
| `.xui`, `.xui-workspace` | `<body class="xui"><div class="xui-workspace">…</div></body>` |
| `.xui-window`, `.xui-titlebar` | `<main class="xui-window"><header class="xui-titlebar"><button class="xui-titlebar__btn">…</button><span class="xui-titlebar__title">App: FILE.DAT</span><div class="xui-titlebar__actions">…</div></header><div class="xui-window__body xui-window__body--flush">…</div></main>` (add `.xui-titlebar--inactive` or `.xui-window--inactive` for unfocused white title bars) |
| `.xui-menubar`, `.xui-menu` | `<nav class="xui-menubar"><div class="xui-menubar__group"><button class="xui-menubar__trigger" aria-expanded="false">File</button><ul class="xui-menu" hidden><li><button class="xui-menu__item"><span class="xui-menu__mark">■</span><span class="xui-menu__label">Open...</span><span class="xui-menu__accel">Alt/O</span></button></li><li><hr class="xui-menu__sep"></li></ul></div><div class="xui-menubar__group xui-menubar__help">…</div></nav>` |
| `.xui-paned`, `.xui-sash` | `<div class="xui-paned"><section class="xui-pane">…</section><div class="xui-sash" role="separator"></div><section class="xui-pane">…</section></div>` |
| `.xui-btn`, `--default`, `.xui-buttons` | `<div class="xui-buttons xui-buttons--spread"><button class="xui-btn xui-btn--default">OK</button><button class="xui-btn">Cancel</button></div>` (modifiers: `--spread`, `--center` via `.xui-buttons--center`, `--end`) |
| `.xui-tabs`, `.xui-tab`, `.xui-tabpanel` | `<div class="xui-tabs" role="tablist"><button class="xui-tab" role="tab" aria-selected="true">Rates</button></div><div class="xui-tabpanel" role="tabpanel">…</div>` |
| `.xui-panel`, `.xui-radio-icons`, `.xui-scale` | `<div class="xui-panel"><h2 class="xui-panel__title">Source</h2><div class="xui-radio-icons"><button class="xui-radio-icon" aria-pressed="true"><span class="xui-radio-icon__glyph">~</span><span>Sine</span></button></div><div class="xui-scale"><div class="xui-scale__header"><label for="s">Gain</label><output class="xui-scale__readout">-12 dB</output></div><div class="xui-scale__ticks"><span class="xui-scale__tick">-60</span><span class="xui-scale__tick">0</span></div><input id="s" type="range" class="xui-scale__range"></div></div>` |
| `.xui-scrollpane`, `.xui-listbox`, `.xui-scrollbar` | `<div class="xui-scrollpane"><ul class="xui-listbox" role="listbox"><li><button class="xui-listbox__item" role="option" aria-selected="true">FILE.DAT;1</button></li></ul><div class="xui-scrollbar"><button class="xui-scrollbar__arrow">…</button><div class="xui-scrollbar__region"><div class="xui-scrollbar__slider"></div></div><button class="xui-scrollbar__arrow">…</button></div></div>` |
| `.xui-optionmenu` | `<div class="xui-optionmenu"><label class="xui-optionmenu__label" for="t">Tier</label><select class="xui-optionmenu__select" id="t"><option>Standard</option></select></div>` |
| `.xui-dialog` | `<dialog class="xui-dialog xui-dialog--modal"><div class="xui-dialog__inner"><div class="xui-dialog__head"><span class="xui-dialog__badge">!</span><div><p class="xui-dialog__msg">Reset fields?</p><p class="xui-dialog__path">[DIR]FILE.DAT</p><p class="xui-dialog__sub">Unsaved entries will be cleared.</p></div></div><form method="dialog" class="xui-buttons xui-buttons--spread"><button class="xui-btn">Yes</button><button class="xui-btn xui-btn--default">Cancel</button></form></div></dialog>` |
| `.xui-iconbox`, `.xui-footer` | `<nav class="xui-iconbox"><div class="xui-iconbox__grid"><button class="xui-iconbox__item" aria-pressed="false"><span class="xui-iconbox__glyph">LC</span><span>Lab_Console</span></button></div></nav>` / `<footer class="xui-footer"><span>READY</span></footer>` |
| `.xui-menu__sub` (submenu icon) | `<button class="xui-menu__item"><span class="xui-menu__label">Font</span><span class="xui-menu__sub" aria-hidden="true"><svg viewBox="0 0 10 10"><polygon points="9,5 4,1 4,3 1,3 1,7 4,7 4,9" fill="none" stroke="currentColor"/></svg></span></button>` (submenu items take no accelerator) |
| `.xui-menu--static` | `<ul class="xui-menu xui-menu--static" role="listbox"><li><button class="xui-menu__item" role="option" aria-selected="true">…</button></li></ul>` (option-menu pop-up or menu drawn open in flow) |
| `.xui-btn.is-pressed` | `<button class="xui-btn is-pressed">Apply</button>` (static MB1-pressed state) |
| `.xui-dialog--static` | `<dialog class="xui-dialog xui-dialog--modal xui-dialog--static" open>…</dialog>` (dialog drawn in place for docs) |
| Disabled controls | native `disabled` on `.xui-field__input`, `textarea`, toggle/radio inputs, `.xui-scale__range`; `.xui-toggle` / `.xui-radio` labels dim automatically |
| `.xui-iconbox__glyph svg` | `<span class="xui-iconbox__glyph"><svg viewBox="0 0 18 18">…</svg></span>` (graphic icon inside an Icon Box tile) |
| **(a) Key–value rows** `.xui-kv` | `<dl class="xui-kv"><div class="xui-kv__row"><dt class="xui-kv__key">Hours</dt><dd class="xui-kv__val">Mon–Fri 08:00–17:30</dd></div></dl>` |
| **(b) Price list** `.xui-pricelist` | `<ul class="xui-pricelist"><li class="xui-pricelist__item"><span class="xui-pricelist__name">Mic Sweep</span><p class="xui-pricelist__desc">20 Hz–20 kHz curve</p><span class="xui-pricelist__price">$185.00</span></li></ul>` |
| **(c) Hero + side facts** `.xui-hero` | `<div class="xui-hero"><div class="xui-hero__main"><p class="xui-hero__kicker">DUA0:[LAB]</p><h1 class="xui-hero__title">Maynard Signal Lab</h1><p class="xui-hero__lead">…</p></div><aside class="xui-hero__facts"><h2 class="xui-hero__facts-title">Hours</h2>…</aside></div>` (stacks facts immediately under lead on mobile before lower sections) |
| **(d) Address block** `.xui-address` | `<address class="xui-address"><span class="xui-address__org">Lab</span><p class="xui-address__line">Tel: <a class="xui-address__link" href="tel:+19785550142">+1 (978) 555-0142</a></p></address>` |
| **(e) Required & error** `.xui-field` | `<p class="xui-legend"><span class="xui-req" aria-hidden="true">*</span> Required field</p><div class="xui-field"><label class="xui-field__label" for="e">Email<span class="xui-req">*</span></label><input class="xui-field__input" id="e" required aria-invalid="true" aria-describedby="h-e err-e"><span class="xui-field__hint" id="h-e">Sent here.</span><span class="xui-field__error" id="err-e" role="alert">Enter a valid email.</span></div>` |
| **(f) Option groups** `.xui-option-group` | `<fieldset class="xui-option-group"><legend class="xui-option-group__legend">Deliverables</legend><div class="xui-option-group__grid"><label class="xui-toggle"><input type="checkbox"><span>Certificate</span></label></div></fieldset>` |

## Voice & copy

- **Capitalisation scope (Appendix A):**
  - **Menus & dialog control labels of 1–3 words:** Title Case, lowercasing articles/prepositions under 5 letters between major words (`Go to Page...`, `Space Between Columns`).
  - **Menus & dialog control labels of 4+ words:** Sentence case (`Delete file when printed`, `Use row and column numbers`).
  - **Push buttons:** Always Title Case (`Go Back`, `Cancel Operation`, `Acknowledged`); sole all-caps exception is `OK`. Avoid ALL-CAPS labels elsewhere (`Null Pointer`, never `NULL POINTER`).
  - **Page headings & dialog messages:** Standard sentences with punctuation (`The file cannot be found.`), omitting a trailing period only if a read-only path ends the sentence.
- **Ellipsis rule (`...`):** Append `...` **only** to menu items or push buttons that open a dialog box soliciting further input (`Open...`, `Options...`, `Book Calibration...`). Never add ellipses to immediate commands (`Save`, `Revert`) or in-page section links.
- **Button ordering & defaults (Sections 5.4.1.2, 6.2.3):** Order dialog buttons `OK / Apply / Reset / Options... / Cancel` or `Yes / No / Cancel` left-to-right. In Caution dialogs, phrase the prompt as a direct question and assign the default double-line border to the **least destructive** action (e.g. `Cancel` when resetting unsaved work). Message dialogs always use `Acknowledged`.
- **Window titles (Section 2.1.2):** Use `Application: FILENAME` (`Lab_Console: MAYNARD_SIGNAL.DAT`). Never put version numbers or transient status messages in the title bar.

## Interaction principles

1. **User control & redundancy:** Offer multiple paths to core actions (pull-down menu, tab/control panel, keyboard shortcut) and let users customize appearance.
2. **Direct manipulation & immediate feedback:** Controls enter a visible pending state on pointer press (`MB1 Pressed`) and commit on release; dragging off cancels without side effects.
3. **Progressive disclosure:** Keep main work areas focused on frequent tasks; move secondary parameters into modeless or secondary dialog boxes (maximum two dialog levels deep).
4. **Minimize competing contrast:** Reserve solid black fills for the single active title bar, selected list row, and pressed/active state so the user's eye lands immediately on focus.
5. **Anticipate errors & support experimentation:** Dim unavailable actions instead of throwing errors, provide `Apply` / `Reset` in modeless panels for safe trial-and-error, and explain recovery in plain language without cryptic codes.
6. **Non-destructive defaults:** Never make an irreversible action the default push button; separate destructive menu items with dotted separators to prevent off-by-one misclicks (Section 4.1.2).
7. **Clear focus ownership:** Clicking a window's work area or title bar transfers input focus (solid black title bar); operating a menu bar or scrollbar does not steal focus unexpectedly (Section 7.1).

## Adapting to a modern website

- **Responsive stacking:** Multi-window workstation grids collapse cleanly to a single column below `860px`; `.xui-hero` stacks side facts directly under the headline/intro so critical hours and specs appear before lower sections. The **Icon Box** doubles as touch-friendly bottom navigation.
- **Web additions (bounded):** Original 1988 XUI had no pointer hover styling on push buttons or underlined web links; this stylesheet adds subtle `#F5F5F5` hover feedback on buttons/rows and crisp `2px` keyboard `:focus-visible` outlines while preserving XUI's 1-bit outline highlight on menu items.
- **Accessibility & touch:** Pure `#000000` on `#FFFFFF` provides 21:1 contrast; all form inputs stay `>= 16px`, buttons expand to `38px` min-height on narrow screens, native `<dialog>`, `<button>`, `<fieldset>`, and `<address>` elements preserve semantics, and `prefers-reduced-motion` strips transitions.
- **How much to apply:** Best suited as a full-site workstation aesthetic for engineering labs, technical archives, audio/DSP tools, or retro-computing showcases; for accents only, borrow the title-bar chrome, double-bordered default buttons, and dotted-separator key–value lists.

## Common mistakes

| Mistake | Fix |
|---|---|
| Giving push buttons Motif 3D bevels or rounded pills | XUI 1988 buttons are **sharp `0px` rectangles** with a **3px stepped solid black drop shadow** and double-line border for defaults |
| Drawing checkmarks (`✓`) inside toggle buttons | XUI toggle buttons display a **solid black inner square** inside a white gap when on (Fig. 3-6) |
| Using solid lines to separate dialog sections or menu groups | Separate dialog sections with **whitespace**; use **dotted horizontal lines** inside menus (Sec. 1.4.1, 4.1.2) |
| Putting `Help` next to `File` or `Cancel` on the left | Place **`Help` flush right** in the menu bar (Sec. 2.2), and put `OK`/`Yes` left and `Cancel` right in dialogs (Sec. 5.4.1.2) |
| Making a destructive button (`Delete`, `Reset`) the default | Section 6.2.3 mandates the **least threatening** action (`Cancel`) as the default push button in Caution boxes |
| Using `<h1>` inside window title bars | Keep title bars as `<span class="xui-titlebar__title">` chrome and put the sole `<h1>` inside `.xui-hero__title` |

## Legal

All guidance is paraphrased in original words from the 1988 *XUI Style Guide*. Do not copy guide text verbatim, embed proprietary Linotype Helvetica or DEC bitmap fonts, or reuse Digital Equipment Corporation / DECwindows logos or trademarks. IBM Plex Sans and IBM Plex Mono are used under the SIL Open Font License. Describe resulting designs as "inspired by DECwindows XUI (1988)" and never imply affiliation with Digital Equipment Corporation, Compaq, or Hewlett-Packard Enterprise.
