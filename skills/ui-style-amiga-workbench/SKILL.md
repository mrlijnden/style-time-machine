---
name: ui-style-amiga-workbench
description: Use when styling, theming or branding a website/app to look like Amiga Workbench 2.0 (Commodore AmigaOS Release 2, 1991) — e.g. "Amiga Workbench 2.0", "Commodore Amiga UI", "Topaz 8 retro", "Amiga cycle gadget", "4-color 3D bevel GUI", "Kickstart 2.0 look".
---

# Amiga Workbench 2.0 (Commodore, 1991)

## Overview

Amiga Workbench 2.0 (Release 2) replaced the flat orange-and-blue look of Workbench 1.x with a disciplined **four-color 3-D workstation aesthetic**: medium steel grey (`#aaaaaa`), pure black (`#000000`), crisp white (`#ffffff`), and signature Amiga slate blue (`#6688bb`). Its three unmistakable visual traits are **upper-left-lit 3-D bevels** (raised for interactive gadgets, recessed for read-only displays and pressed states), **Amiga-blue active window frames** carrying close, zoom, and depth gadgets, and the iconic **split-chamber cycle gadget** alongside 50% dot-grid ghosting on disabled controls.
Source: [Amiga User Interface Style Guide (1991) on aresluna.org](https://aresluna.org/ui-style-guides/Commodore%20Amiga/Amiga%20User%20Interface%20Style%20Guide%20(1991).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own stylesheet folder (e.g. `css/amiga-workbench/`), because every `ui-style-*` skill ships the same two filenames.
2. Load `tokens.css` first (which imports **Pixelify Sans** and **IBM Plex Mono** from Google Fonts and sets `color-scheme: light`), then load `components.css`.
3. Add `class="amiga"` to `<body>`. Default is the classic 4-color Workbench 2.0 palette; set `data-theme="a2024"` on `<html>` to switch to the four-shade monochrome grey-scale monitor palette documented in Chapter 2 of the guide.
4. **Read `example.html` before building** to follow the exact markup structure for the screen title/menu bar, active/inactive windows, cycle gadget, proportional scroll gadget, ASL-style requester, and all six content patterns.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--amiga-grey` (Pen 0) | `#aaaaaa` | 12-bit `$AAA`; workspace, window interior, gadget face |
| `--amiga-black` (Pen 1) | `#000000` | 12-bit `$000`; ink, shadow bevels, borders |
| `--amiga-white` (Pen 2) | `#ffffff` | 12-bit `$FFF`; shine bevels, light menus, text inputs |
| `--amiga-blue` (Pen 3) | `#6688bb` | 12-bit `$68B`; active window frame, pressed/selected fill |
| `--amiga-font-ui` | `Pixelify Sans`, monospace | OFL substitute for Topaz 8/9 UI chrome |
| `--amiga-font-body` | `IBM Plex Mono`, monospace | OFL substitute for Topaz body/data legibility |
| `--amiga-bevel-h` / `-v` | `1px` / `2px` | Echoes 640×200 non-square 2:1 pixel bevels (Fig. 2.2) |
| `--amiga-radius` | `0px` | Sharp rectangular geometry (except chamfered radios) |
| `--amiga-group-gap` | `16px` | Enforced space after checkbox/radio option groups |

## Typography

- **Original:** **Topaz 8** (8×8 px monospace) is the guaranteed baseline font across the 1991 guide; every window, menu, and gadget layout had to fit inside a `640 × 200` NTSC screen in Topaz 8, falling back to Topaz 8 if a user's larger proportional screen font overflowed (Ch. 2 p. 18, Ch. 4 p. 40, Ch. 5 p. 54, Ch. 6 p. 73).
- **Web substitutes (freely licensed):** **Pixelify Sans** (OFL, 400–700) for screen bar, window titles, menus, buttons, cycle gadgets, and headings; **IBM Plex Mono** (OFL, 400–700) for paragraphs, tables, addresses, prices, and text inputs. Never embed proprietary Amiga ROM fonts.
- **Scale by role:** Screen & window titles `15px` bold (`Pixelify Sans`); hero `<h1>` `clamp(22px, 3vw, 28px)` bold; buttons/menus/labels `14px` semibold; body copy, inputs, and prices `14px` (`IBM Plex Mono`); status bars, memory readouts, and inline error notes `12px–13px`.

## Colour

| Role | Workbench 2.0 (default) | A2024 Greyscale (`data-theme="a2024"`) |
|---|---|---|
| Workspace & window interior | `#aaaaaa` | `#b2b2b2` |
| Active window frame & selection | `#6688bb` (text `#000000`, 5.8:1) | `#787878` (text `#ffffff`, 4.5:1) |
| Inactive window frame | `#aaaaaa` (text `#000000`, 9.0:1) | `#b2b2b2` (text `#000000`) |
| Shine bevel & menu bar face | `#ffffff` | `#ffffff` |
| Shadow bevel & primary ink | `#000000` | `#000000` |
| Inline error badge | `#8c0000` on `#ffffff` + `[!]` | `#000000` on `#ffffff` + `[!]` |

**How 3-D bevels work (Ch. 2, pp. 20–21):** Light shines from the **upper left** and casts shadows to the **lower right**. Every **raised** (clickable/modifiable) control gets a white top/left border (`1px` top, `2px` left) and a black bottom/right border (`1px` bottom, `2px` right). **Recessed** (read-only display boxes, troughs, and pressed buttons) invert those pens (`#000000` top/left, `#ffffff` bottom/right). Editable string gadgets use a **double groove** (recessed outer border + raised inner hairline, Fig. 5.15). Disabled controls never dim via opacity; they apply a **50% dot-grid ghosting pattern** (Fig. 2.4).

## Layout & spacing

- **640 × 200 discipline:** Keep windows structured, compact, and scannable; constrain desktop screens to `max-width: 1020px` with `16px` outer padding.
- **Window chrome:** `28px` title bar height, `5px` active blue side/bottom frame borders, `14px` interior padding, `18px` vertical separation between stacked windows.
- **Overlapping & multi-window rhythm:** The guide recommends offsetting successive windows by title-bar height + `1px` so depth gadgets stay reachable (Fig. 4.2); on responsive web pages, place secondary support windows side-by-side (`16px` gap) on desktop and stack vertically below `820px`.
- **Action placement (Ch. 5, p. 59, Fig. 5.7):** Positive or continuing actions (`Save`, `Retry`, `Send Booking`) sit on the **lower left**; negative or exit actions (`Cancel`, `Stop`) sit on the **lower right**.
- **Option groups:** Enforce `--amiga-group-gap: 16px` below every radio or checkbox fieldset before the next control.

## Components

| Component | Look | States | Class(es) |
|---|---|---|---|
| Screen / Menu Bar | Sticky white bar (`2px` black bottom border), pull-down menus with `[A]` shortcuts, `»` submenus, `?` toggles, memory readout, screen depth gadget | hover/open = black invert; disabled = 50% stipple | `.amiga-menubar`, `.amiga-menu`, `.amiga-menu__item`, `--toggle`, `.amiga-menu__key`, `.amiga-menu__sub` |
| Window | Active `#6688bb` frame (`#aaaaaa` when inactive), close (left), drag rules, zoom + depth (right), recessed `#aaaaaa` interior, sizing corner | active / `--inactive` / `--zipped` | `.amiga-window`, `__bar`, `__title`, `__frame`, `__body`, `__foot`, `__size`, `.amiga-sysbtn` |
| Action Gadget | Raised 3-D bevel rectangle, underlined key accelerator | hover = lifted grey; pressed = recessed `#6688bb`; primary = double inner bevel; disabled = 50% stipple | `.amiga-btn`, `--primary`, `.amiga-actions`, `--start` |
| Cycle Gadget / Select | Raised rectangle split by a vertical groove: loop-arrow glyph left, current value centered | active = recessed `#6688bb`; Shift+click cycles backward | `.amiga-cycle`, `__glyph`, `__val`, `.amiga-select` |
| Text / Date / Time Field | Double-grooved channel on white fill; supports `text`, `email`, `date`, `time`, `datetime-local`, `textarea` | focus = `#6688bb` outline; invalid = inner error frame + recessed `[!]` error strip | `.amiga-field-row`, `.amiga-label`, `.amiga-field`, `.amiga-error`, `.amiga-legend`, `.amiga-req` |
| Check Box | Slightly-wide raised 3-D square (`22×19px`) with chunky black checkmark | unchecked / checked / focus | `.amiga-check`, `.amiga-option`, `.amiga-optgroup` |
| Radio Button | Chamfered 3-D square (`20×18px`); selected recesses with blue center block | unselected / selected / focus | `.amiga-radio`, `.amiga-option`, `.amiga-optgroup` |
| Scrolling List & Scroll Gadget | Recessed list box beside a recessed scroll trough, blue proportional thumb, and two bottom-stacked arrow buttons (`▲`/`▼`) | hover / `aria-selected="true"` = `#6688bb` | `.amiga-scrollpane`, `.amiga-list`, `__item`, `.amiga-scrollbar`, `__box`, `__thumb`, `__arrow` |
| Slider & Palette Gadget | Recessed horizontal trough with beveled `#6688bb` thumb; 4-swatch recessed pen grid | drag / `aria-pressed="true"` | `.amiga-slider-row`, `.amiga-slider`, `.amiga-palette`, `__swatch` |
| Display Box & Well | Single recessed bevel (`#000` top/left, `#fff` bottom/right) for read-only stats or grouped info | static read-only | `.amiga-display`, `.amiga-well` |
| Tabs & Data Table | Raised 3-D tabs (active turns `#6688bb`) above beveled panel; grid-lined table with blue header | `aria-selected="true"` | `.amiga-tabs`, `__list`, `__tab`, `__panel`, `.amiga-table-wrap`, `.amiga-table` |
| Requester Dialog | Native `<dialog>` with active blue bar, depth gadget, recessed message panel, lower-left positive / lower-right Cancel | modal `showModal()` | `.amiga-requester`, `__body`, `__msg` |
| Workbench Icons | Raised bevel icon tiles with 4-color pixel SVG artwork | `aria-pressed="true"` = recessed blue + inverted label | `.amiga-icons`, `.amiga-icon`, `__box`, `__label` |
| Mobile Navigation | Horizontal wrap strip of raised bevel jump buttons shown below `700px` | active = recessed `#6688bb` | `.amiga-mobnav`, `__link` |

### Title-bar & heading semantics rule

The **page's single `<h1>`** always lives inside the primary window's hero body (`.amiga-hero__h1`), so the primary window's title bar uses a non-heading `<span class="amiga-window__title">`. Secondary windows use `<h2 class="amiga-window__title">` in their title bar when that bar names the section, and `<dialog>` requesters label themselves via `aria-labelledby` on `<span class="amiga-window__title">`.

### Content patterns

- **(a) Key–value rows (`.amiga-kv`):** `<dl>` with `Pixelify Sans` bold `<dt>` left and right-aligned `<dd>`, divided by crisp 2-tone bevel rules.
- **(b) Price list (`.amiga-pricelist`):** Service name + recessed price badge at **body size (`14px` bold, never caption size)** on the header row, with muted description below.
- **(c) Hero / site header (`.amiga-hero`):** Two-column grid placing the `<h1>` and lead on the left and a recessed side facts card (`.amiga-hero__facts` + `.amiga-kv`) on the right; stacks cleanly below `740px` so headline and facts appear before all other sections.
- **(d) Address / contact block (`.amiga-address`):** Semantic `<address>` inside a support window or footer with full, selectable `tel:` and `mailto:` link text.
- **(e) Required fields & validation errors:** Visible `*` marker (`.amiga-req`), native `required` (`aria-required` only for custom widgets), `.amiga-legend` above the form, and `aria-invalid="true"` paired with `aria-describedby` pointing to a monochrome-safe `[!]` `.amiga-error` strip.
- **(f) Option groups (`.amiga-optgroup`):** `<fieldset>` enforcing `margin-bottom: 16px` (`--amiga-group-gap`) between checkbox/radio groups and the next field.
- **Footers (`.amiga-footer`):** Single-row recessed Workbench status bar summarizing location/palette and offering a top-of-screen link.

### Markup cheatsheet (public API)

Every prefixed class used in `example.html` (unprefixed classes in `example.html` are page-layout grids only):

| Class(es) | Minimal markup |
|---|---|
| `.amiga`, `.amiga-skip`, `.amiga-screen` | `<body class="amiga"><a class="amiga-skip" href="#main">Skip</a><main class="amiga-screen">…</main></body>` |
| `.amiga-menubar`, `.amiga-menu`, `.amiga-menu-wrap` | `<header class="amiga-menubar"><div class="amiga-menubar__left"><span class="amiga-menubar__brand">Workbench 2.0</span><nav class="amiga-menubar__nav"><div class="amiga-menu-wrap"><button class="amiga-menubar__btn" aria-expanded="false" aria-controls="m1">Project</button><ul class="amiga-menu" id="m1" hidden><li><button class="amiga-menu__item">New <span class="amiga-menu__key"><span class="amiga-menu__amiga">A</span>N</span></button></li><li class="amiga-menu__sep"></li><li><button class="amiga-menu__item amiga-menu__item--toggle" role="menuitemcheckbox" aria-checked="true">Create Icons?</button></li><li><a class="amiga-menu__item" href="#s">Presets <span class="amiga-menu__sub">»</span></a></li></ul></div></nav></div><div class="amiga-menubar__right"><span class="amiga-menubar__mem">981848 graphics mem</span><button class="amiga-sysbtn amiga-sysbtn--screen" aria-label="Depth">…</button></div></header>` |
| `.amiga-mobnav`, `__link` | `<nav class="amiga-mobnav"><a class="amiga-mobnav__link" href="#main">Workshop</a></nav>` |
| `.amiga-icons`, `.amiga-icon`, `__box`, `__label` | `<section class="amiga-icons"><button class="amiga-icon" aria-pressed="true"><span class="amiga-icon__box"><svg>…</svg></span><span class="amiga-icon__label">Copperbar</span></button></section>` |
| `.amiga-window`, `.amiga-window--inactive`, `.amiga-window--zipped`, `.amiga-sysbtn` (`--close`, `--zoom`, `--depth`) | `<section class="amiga-window"><div class="amiga-window__bar"><button class="amiga-sysbtn amiga-sysbtn--close">…</button><span class="amiga-window__title">Title</span><button class="amiga-sysbtn amiga-sysbtn--zoom">…</button><button class="amiga-sysbtn amiga-sysbtn--depth">…</button></div><div class="amiga-window__frame"><div class="amiga-window__body">…</div><div class="amiga-window__foot"><span>Status</span><span class="amiga-window__size">…</span></div></div></section>` |
| `.amiga-btn`, `.amiga-btn--primary`, `.amiga-actions`, `.amiga-actions--start`, `.amiga-actions__group` | `<div class="amiga-actions"><div class="amiga-actions__group"><button class="amiga-btn amiga-btn--primary"><u>S</u>ave</button></div><button class="amiga-btn"><u>C</u>ancel</button></div>` (spreads positive left / Cancel right by default; add `.amiga-actions--start` to left-pack) |
| `.amiga-cycle`, `__glyph`, `__val` | `<button type="button" class="amiga-cycle"><span class="amiga-cycle__glyph"><svg>…</svg></span><span class="amiga-cycle__val">PAL 50 Hz</span></button>` |
| `.amiga-select` | `<select class="amiga-select"><option>PAL 50 Hz</option></select>` |
| `.amiga-field-row`, `.amiga-label`, `.amiga-field`, `.amiga-error`, `.amiga-legend`, `.amiga-req` | `<p class="amiga-legend">Marked <span class="amiga-req">*</span> required.</p><div class="amiga-field-row"><label class="amiga-label" for="f">Name <span class="amiga-req">*</span></label><input class="amiga-field" id="f" required aria-describedby="e"><p class="amiga-error" id="e" hidden>[!] Required.</p></div>` |
| `.amiga-optgroup`, `__legend`, `__items` (`--row`), `.amiga-option`, `.amiga-radio`, `.amiga-check` | `<fieldset class="amiga-optgroup"><legend class="amiga-optgroup__legend">Medium</legend><div class="amiga-optgroup__items amiga-optgroup__items--row"><label class="amiga-option"><input class="amiga-radio" type="radio" name="m"><span>Betacam SP</span></label></div></fieldset>` |
| `.amiga-scrollpane`, `.amiga-list`, `__item`, `.amiga-scrollbar`, `__box`, `__thumb`, `__arrow` | `<div class="amiga-scrollpane"><ul class="amiga-list" role="listbox"><li><button class="amiga-list__item" role="option" aria-selected="true"><span>Item</span></button></li></ul><div class="amiga-scrollbar"><div class="amiga-scrollbar__box"><div class="amiga-scrollbar__thumb"></div></div><button class="amiga-scrollbar__arrow">▲</button><button class="amiga-scrollbar__arrow">▼</button></div></div>` |
| `.amiga-slider-row`, `.amiga-slider`, `.amiga-palette`, `__swatch` | `<div class="amiga-palette"><button class="amiga-palette__swatch" aria-pressed="true"></button></div><div class="amiga-slider-row"><label class="amiga-label">Gain</label><input class="amiga-slider" type="range"><span class="amiga-display">11/15</span></div>` |
| `.amiga-display`, `.amiga-well` | `<div class="amiga-well"><span class="amiga-display">Sync = PAL 50 Hz</span></div>` |
| `.amiga-tabs`, `__list`, `__tab`, `__panel` | `<div class="amiga-tabs"><div class="amiga-tabs__list" role="tablist"><button class="amiga-tabs__tab" role="tab" aria-selected="true" aria-controls="p1">Rates</button></div><div class="amiga-tabs__panel" role="tabpanel" id="p1">…</div></div>` |
| `.amiga-table-wrap`, `.amiga-table` | `<div class="amiga-table-wrap"><table class="amiga-table"><thead><tr><th>Standard</th></tr></thead><tbody><tr><td>PAL</td></tr></tbody></table></div>` |
| `.amiga-requester`, `__body`, `__msg` | `<dialog class="amiga-requester"><div class="amiga-window__bar"><span class="amiga-window__title">App</span></div><div class="amiga-requester__body"><p class="amiga-requester__msg">File changed.</p><form method="dialog" class="amiga-actions">…</form></div></dialog>` |
| `.amiga-requester--static` | `<dialog class="amiga-requester amiga-requester--static" open>…</dialog>` (requester drawn in place for docs) |
| `.amiga-gauge`, `__fill` | `<div class="amiga-gauge" role="meter" aria-valuenow="82"><div class="amiga-gauge__fill" style="width:82%"></div></div>` (disk fuel gauge) |
| Disabled / ghosted gadgets | native `disabled` on `.amiga-btn`, `.amiga-menu__item`, an `.amiga-option`'s input, an `.amiga-field` in `.amiga-field-row`, or an `.amiga-slider` in `.amiga-slider-row` lays the 50% ghosting stipple over the whole gadget and label; `.amiga-ghosted` does the same for anything else |
| Pressed action gadget (static) | `<button class="amiga-btn" aria-pressed="true">Play</button>` (recessed blue) |
| `.amiga-hero`, `__h1`, `__lead`, `__facts`, `__facts-title` | `<div class="amiga-hero"><div><h1 class="amiga-hero__h1">Title</h1><p class="amiga-hero__lead">…</p></div><aside class="amiga-hero__facts"><h2 class="amiga-hero__facts-title">Hours</h2>…</aside></div>` |
| `.amiga-kv`, `.amiga-pricelist` (`__head`, `__name`, `__price`, `__desc`), `.amiga-address`, `.amiga-footer` | `<dl class="amiga-kv"><div><dt>Mon</dt><dd>09:00</dd></div></dl>` / `<ul class="amiga-pricelist"><li><div class="amiga-pricelist__head"><h3 class="amiga-pricelist__name">Pkg</h3><span class="amiga-pricelist__price">£480</span></div><p class="amiga-pricelist__desc">…</p></li></ul>` / `<address class="amiga-address">…</address>` / `<footer class="amiga-footer">…</footer>` |

## Voice & copy

- **Capitalisation scope:** Use Title Case for UI labels (menus, buttons, cycle values, window titles: `Send Booking`, `New Drawer`, `Create Icons?`). Use Title Case for main page headings (`Copperbar Video & Pixel Titling`) and normal sentence case for body paragraphs, requester prose, and inline errors.
- **Ellipsis scope:** Append `...` **only** to menu items and action gadgets that open a requester or additional window (`Open...`, `About Copperbar...`, `Cancel...` when opening a confirmation requester, Ch. 5 p. 59, Ch. 6 p. 77). Never add `...` to in-page anchor links or immediate actions (`Save`, `Print`).
- **Terse, plain action verbs:** Prefer 1–3 clear words (`Stop` instead of `Abort`; `Cancel` only when the user backs out with zero side effects, Ch. 5 pp. 58–59). Never place two identical buttons (`Continue` / `Continue`) in a requester (Fig. 4.10).
- **Toggle menus:** End boolean menu toggles with a question mark and indent for a checkmark (`Create Icons?`, Ch. 6 p. 77).
- **Requester wording:** Name the application in the requester title bar and state the exact file or item affected in the body (`Booking.doc has been changed.`, Ch. 4 pp. 46, 49–50).

## Interaction principles

- **Trigger on button release:** Fire actions on pointer release, never downpress, so users can roll off a gadget to abort (Ch. 2 p. 24, Ch. 5 p. 58).
- **Consistent 3-D affordances:** Raised means clickable or editable; recessed means read-only display or currently depressed (Ch. 2 p. 21).
- **Never rely on color alone:** Pair color changes with bevel inversion, checkmarks, text prefixes (`[!]`), and stippled ghosting so everything works on monochrome displays (Ch. 2 p. 16).
- **Cycle vs radio vs scrolling list:** Use a check box for on/off toggles, radio buttons for a few always-visible choices, a cycle gadget for compact single-value cycling (Shift+click reverses), and a scrolling list above ~12 choices (Ch. 5 pp. 64–65).
- **Keyboard parity:** Support `Tab` / `Shift+Tab` field traversal, `Escape` to dismiss menus/requesters, and underlined mnemonic hints on gadgets (Ch. 5 pp. 55, 68).
- **Safe exit from every requester:** Always provide a clear non-destructive `Cancel` path on the lower right (Ch. 4 p. 49).
- **Ghost unavailable commands:** Never let a user click a control that silently does nothing; ghost it with the 50% dot grid instead (Ch. 2 p. 22, Ch. 6 p. 76).

## Adapting to a modern website

- **Web additions (bounded):** Workbench 2.0 had no pointer hover highlight on gadgets and hid menus behind right-click. On the web, keep menus visible in the top screen bar, add only a restrained `#b6b6b6` hover shift on buttons/list rows, and show visible `2px` keyboard focus outlines.
- **Responsive layout:** Collapse two-column window grids below `820px`, stack hero facts below `740px`, and replace desktop pull-down menus with `.amiga-mobnav` below `700px`. Keep interactive targets ≥ `30px` tall (`32px` on mobile nav/fields) and avoid viewport-height (`vh`) locks on wrappers.
- **Accessibility:** `#000000` on `#aaaaaa` (9.0:1), `#000000` on `#6688bb` (5.8:1), and `#000000` on `#ffffff` (21:1) all pass WCAG AA/AAA. Use native `<dialog>`, `<button>`, `<fieldset>`, `<address>`, and respect `prefers-reduced-motion`.
- **Whole site vs accents:** Works best as a full-screen Workbench layout for creative studios, retro computing/video archives, and tool dashboards; for editorial blogs, borrow the window chrome, cycle gadget, and recessed display boxes selectively.

## Common mistakes

| Mistake | Fix |
|---|---|
| Putting `Cancel` on the left and `OK`/`Save` on the right | Amiga puts the **positive choice on the lower left** and **Cancel on the lower right** (Fig. 5.7) |
| Using white text on `#6688bb` active window title bars | Use **`#000000` black text** on `#6688bb` (5.8:1 WCAG AA and faithful to Figs. 4.2, 4.5, 5.3) |
| Fading disabled buttons with `opacity: 0.4` | Apply Amiga's **50% 2×2 dot-grid ghosting** overlay (Fig. 2.4) |
| Using a plain dropdown chevron instead of a Cycle Gadget | Include the **split vertical groove + circular loop-arrow glyph** on the left chamber (Fig. 5.12) |
| Splitting scroll arrows to top and bottom like macOS/Windows | Stack **both scroll arrows (`▲`/`▼`) together at the bottom** of the scroll gadget (Fig. 5.9) |
| Giving read-only badges raised bevels | Raised = clickable; **recessed** (`#000` top/left, `#fff` bottom/right) = read-only display box (Fig. 5.16) |

## Legal

All guidance here is paraphrased from the 1991 manual; do not paste text or reuse Commodore/Amiga trademarks, Boing Ball artwork, or proprietary ROM fonts (Topaz). **Pixelify Sans** and **IBM Plex Mono** are open-source fonts under the SIL Open Font License. Describe built sites as "inspired by Commodore Amiga Workbench 2.0 (1991)" and never imply affiliation with or endorsement by Commodore or current Amiga trademark holders.
