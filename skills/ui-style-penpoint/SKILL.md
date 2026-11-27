---
name: ui-style-penpoint
description: Use when styling, theming or branding a website/app to look like GO PenPoint (GO Corporation pen computer OS, 1991–1993) — e.g. "PenPoint look", "GO Corp pen tablet UI", "notebook with tabs metaphor", "Table of Contents with dotted leaders", "1-bit stippled pen computer", "retro pen computing look", "EO / NCR tablet style".
---

# GO PenPoint (GO Corporation, 1991)

## Overview

PenPoint is the pen-first operating system GO Corporation built for early-1990s slate computers. Instead of overlapping windows it presents a **paper Notebook**: one document per page, a **Table of Contents** as page 1, **rounded Notebook Tabs** sticking out of the right edge, a centred **Title Line** with `< 1 >` page-turn arrows, a **Menu Line** of plain-text menus underlined by a **double dotted rule**, and a **Bookshelf** of utility icons below. Everything is 1-bit black on white: depth comes from **dotted hairlines, checkerboard stipples and solid black offset shadows**, never from gradients or colour. Pill-shaped raised buttons appear only on the stippled grey command line of sheets and notes.
Source: [PenPoint UI Design Guidelines (1991)](https://aresluna.org/ui-style-guides/PenPoint/PenPoint%20UI%20Design%20Guidelines%20(1991).pdf) on aresluna.org (*PenPoint User Interface Design Guide*, Rev. 0.5, 2/15/91).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/penpoint/`), since every style skill ships files with these names. `tokens.css` imports **IBM Plex Sans** and **IBM Plex Mono** from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="pen"` on `<body>`. The default is `color-scheme: light` white paper with black ink. For the optional greenish reflective-LCD tint, set `data-theme="lcd"` on `<html>`. There is no dark mode, because the original had none.
4. Build the page as `.pen-desktop > .pen-shell > (.pen-notebook + .pen-tabs)`, followed by `.pen-bookshelf`. Dialogs (`.pen-sheet`, `.pen-note`) go at the end of `<body>`.
5. **Read `example.html` before you build.** It shows a 4-page notebook (Contents, Services, Intake form, Contact) with working tabs, page-turn arrows, tap-tap menus, menu checklists, a modeless-style option sheet and a confirmation note.

Files: `tokens.css` (`--pen-*`), `components.css` (`.pen-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--pen-paper` / `--pen-ink` | `#ffffff` / `#000000` | 1-bit paper and ink (observed, Fig. 1) |
| `--pen-grey-light` | `#cccccc` | Command-line base under the stipple (observed, Figs. 2, 36) |
| `--pen-desk` | `#e6e6e6` + `--pen-stipple-12` | Surface around the notebook (adapted) |
| `--pen-stipple-12/25/50/75` | 1-bit SVG data URIs | The four fill tones of the Drawing palette (observed, plate 4) |
| `--pen-disabled` | `#767676` | Inactive commands; the guide says "light grey" (adapted for AA contrast) |
| `--pen-font-sans` / `--pen-font-mono` | IBM Plex Sans / IBM Plex Mono | Free stand-ins for PenPoint's bitmap sans and Courier |
| `--pen-text-sm` / `-base` / `-md` | `14px` / `15px` / `16px` | Menus and labels / body / Title Line and fields |
| `--pen-border-dotted` | `1px dotted #000` | All rules: Title Line, Menu Line, TOC leaders, fields |
| `--pen-edge-thickness` | `5px` | Stippled stacked-page edge on the notebook's right and bottom (observed) |
| `--pen-shadow-menu` / `--pen-shadow-tab` | `3px 3px 0 #000` / `2px 2px 0 #000` | Hard offset shadows, never blurred |
| `--pen-radius-tab` / `--pen-radius-pill` | `8px` / `999px` | Notebook Tab outer corners / raised command buttons |
| `--pen-tab-width` | `34px` | Right-edge tab strip with vertical labels |
| `--pen-label-col` | `152px` | Bold label column of the two-column sheet layout (p. 58) |
| `--pen-group-gap` | `20px` | Gap after any checklist or checkbox group |
| `--pen-icon-sm` / `--pen-icon-lg` | `16px` / `32px` | Stated icon sizes (p. 98) |

## Typography

- **Original:** PenPoint drew its UI in a plain, open sans-serif bitmap face at screen sizes (Fig. 1), with Courier-style monospace in some fields. Section names in the Table of Contents are **bold** and document names regular (p. 12). Labels in sheets are **bold followed by a colon** (p. 58). Note titles are *italic* (`Note from PenPoint...`) and note messages are bold (Fig. 52).
- **Web substitutes:** **IBM Plex Sans** (400/600/700, OFL) for all UI and prose and **IBM Plex Mono** (400/600) for page numbers, prices, comb fields and the Title Line status. Do not embed GO's or Apple's bitmap fonts.
- **Roles:**
  - Title Line: `16px` semibold (600), centred.
  - Menu Line labels and menu commands: `14px` regular. An open menu's label turns bold on a 50% stipple.
  - Body, TOC entries, prices: `15px`, line-height 1.5.
  - Section headings (`.pen-section__title`): `18px` bold over a dotted rule.
  - Page `<h1>` (`.pen-hero__title`): `24px` bold.
  - Notebook Tab and Bookshelf labels, footer: `12px`.
  - Form fields: `16px`, which also stops iOS from zooming.

## Colour

PenPoint has no colour, only ink, paper and stipple densities (plate 4 shows white, 25%, 50% and solid black fills).

| Role | Token | Value |
|---|---|---|
| Surface (pages, menus, sheets) | `--pen-paper` | `#ffffff` |
| Text, rules, frames, shadows | `--pen-ink` | `#000000` (21:1) |
| Command line (sheets and notes) | `--pen-grey-light` + `--pen-stipple-25` | stippled grey |
| Stacked page edge, open menu label, sheet bezel | `--pen-stipple-50` | 50% checkerboard |
| Secondary text | `--pen-grey-dark` | `#4d4d4d` (8.4:1) |
| Disabled | `--pen-disabled` | `#767676` (4.5:1) |
| Invalid field / error background | `--pen-error-bg` | `#f2f2f2` |
| Highlight (hover/press) | ink fill, paper text | inverted black |

**How depth is built:** there are no bevels on paper. The notebook gets a 5px **50% stipple** strip on its right and bottom (the stacked pages) with a centred black grip. Menus, tabs, facts cards and sheets cast **solid black offset shadows**. Raised command buttons are the one beveled control: a 1px black capsule with a 1.5px white inset at top-left and a 1.5px black inset at bottom-right, and they sit only on the stippled grey command line (Fig. 2). Selection and press **invert** to a solid black fill.

## Layout & spacing

- **Notebook shell:** `.pen-shell` is a grid of `minmax(0,1fr) 34px`: the notebook, then the tab strip. Max width is `860px`, centred on the stippled desk. The Bookshelf sits centred below the notebook.
- **Notebook stack, top to bottom:** Title Line (`min-height 36px`, single dotted rule) → Menu Line (two dotted rules 4px apart) → Work Area (`.pen-page` padded `20px 24px`, with the borderless `22px` Scroll Margin on the right) → optional Cork Margin (double dotted rule on top) → footer.
- **Sheet layout (p. 58):** two columns, bold labels with colons on the left (`152px`) and values on the right, **both left-justified** and on the same baseline. Rows are `16px` apart (`.pen-form` gap).
- **Option groups:** each checklist/checkbox group ends with `--pen-group-gap` (`20px`). The rule `.pen-field-row:has(.pen-checklist)` keeps that space inside grid forms too.
- **Command line:** `12px` gaps between pills and `12px 16px` padding. It is right-aligned by default; use `--start` for left-aligned (option sheets, Fig. 36) and `--center` for centred (notes, Fig. 52).
- **Heading rule (unambiguous):** the Title Line is chrome. It names the current page in a `<div>` and is never a heading. The page's single `<h1>` is `.pen-hero__title` inside the first notebook page. Section titles are `<h2 class="pen-section__title">`. Sheet and note headers are `<header>` elements referenced by `aria-labelledby`, not headings.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Desk & shell | Stippled desk, notebook + tab strip | stacks below `720px` | `.pen`, `.pen-desktop`, `.pen-shell` |
| Notebook (window) | White page, dotted top/left, stippled right/bottom edge, black grip | — | `.pen-notebook`, `__grip` |
| Title Line | Status at left (mono), centred title, `< n >` at right | arrow hover gets a stipple, press inverts, disabled is grey | `.pen-titleline`, `__left`, `__title`, `__turn`, `__arrow`, `__num` |
| Menu Line + menu | Plain-text labels; menu has a 1px frame and `3px` black shadow | open label is bold on a 50% stipple; command hover inverts; disabled is grey | `.pen-menubar`, `__wrap`, `__btn`, `.pen-menu`, `__item`, `__sep` |
| Menu checklist | Checkmark column + **single** dotted bar (one-of) or **double** dotted bar (many) | `aria-pressed` | `.pen-menu__group`, `--multi`, `__check`, `__mark`, `__bar` |
| Notebook Tabs (tabs) | Vertical labels, rounded right corners, `2px` shadow | selected is bold and merges into the page edge | `.pen-tabs`, `.pen-tab` |
| Scroll Margin (scrollbar) | Borderless; ▲ ▼ arrows, stippled track, dark thumb | arrow hover inverts | `.pen-workarea`, `.pen-scrollmargin`, `__arrow`, `__track`, `__thumb` |
| Native scroll pane | Dotted box, thin black thumb | — | `.pen-scrollpane` |
| Cork Margin | Double dotted top rule, dotted pill chips | chip hover inverts | `.pen-cork`, `__label`, `__chip` |
| Bookshelf (mobile nav too) | Row of labelled 1-bit icons below the notebook | hover shows a dotted box; pressed inverts | `.pen-bookshelf`, `__item`, `__icon`, `__label` |
| Raised button (+ default) | Pill on the grey command line with white/black inset bevel; default has a 2px rim and bold text | press inverts; disabled is dotted and grey | `.pen-btn`, `.pen-btn--default`, `.pen-cmdbar` |
| Outlined button | Dotted capsule on white paper (hyperlink button, Fig. 3) | hover goes solid; press inverts | `.pen-btn--outline` |
| Square button | Small shadowed square + long label (Fig. 5) | square stipples on hover, black on press | `.pen-btn--square` |
| Half-outlined link | Dotted underline curving up at the right end, inline in prose (Fig. 4) | hover goes solid; press inverts | `.pen-link-btn` |
| Fill-in field | Text on a dotted baseline (Fig. 23). Covers text, email, tel, `date`, `time`, `datetime-local` and textarea (boxed) | focus is a solid 2px baseline; `aria-invalid` grey fill; disabled grey | `.pen-field`, `.pen-field--boxed` |
| Overwrite field | U-shaped dotted comb cells, one character each (Fig. 22) | focus is a solid base | `.pen-comb`, `__cell`, `__sep` |
| Pop-up checklist (select) | `▸` + current value on a dotted baseline (Fig. 9) | focus is a solid base | `.pen-popup-select` |
| Checklist (radio / checkbox) | Bold ✓ column + single (radio) or double (multi) dotted bar (Figs. 7–10) | checked shows the ✓; focus outlines the text | `.pen-checklist`, `--multi`, `__opt`, `__mark`, `__bar`, `__text` |
| Checkbox | Dotted square, bold ✓ (Fig. 11) | checked | `.pen-checkbox` |
| Boxed list | Dotted tiles; the chosen one gets a solid 2px frame (Fig. 13) | `aria-pressed` | `.pen-boxed-list`, `.pen-boxed-opt`, `.pen-swatch--0/25/50/100` |
| Table of Contents (list) | Folder/document icons, bold sections, indented docs, dotted leaders, page numbers | row hover inverts | `.pen-toc`, `__item`, `--section`, `--doc`, `__btn`, `__name`, `__leader`, `__page` |
| Table | Solid 2px header rule, dotted row rules, mono right column | — | `.pen-table` |
| Option sheet (dialog) | Stippled bezel, peel corner top-left, `Object ▸ Category` header over a double dotted rule, command line | — | `.pen-sheet`, `__frame`, `__hdr`, `__cat`, `__body`, `.pen-peel` |
| Note (alert) | Same bezel, *italic* `Note from …` header, bold message, centred command line | — | `.pen-note`, `__frame`, `__hdr`, `__msg` |
| Icons | 16px 1-bit line glyphs, square caps, `currentColor` | — | `.pen-icon`, `--lg` (22px in the Bookshelf) |
| Gesture card | Boxed glyph + name + action | hover goes solid with a shadow | `.pen-gestures`, `.pen-gesture`, `__glyph`, `__name`, `__desc` |

**Mobile navigation:** below `720px` the Notebook Tabs move above the notebook as a horizontal, scrollable strip with rounded top corners. The Title Line drops its status readout, and the Bookshelf wraps.

### Markup cheatsheet (public API)

`example.html` uses no unprefixed layout classes. Every class it uses is listed here.

| Class | Minimal markup |
|---|---|
| `.pen`, `.pen-desktop`, `.pen-shell` | `<body class="pen"><div class="pen-desktop"><div class="pen-shell"><main class="pen-notebook">…</main><div class="pen-tabs" role="tablist">…</div></div><nav class="pen-bookshelf">…</nav></div></body>` |
| `.pen-notebook__grip` | `<span class="pen-notebook__grip" aria-hidden="true"></span>` (last child of `.pen-notebook`) |
| `.pen-titleline` | `<header class="pen-titleline"><div class="pen-titleline__left"><span>Page 1 of 4</span></div><div class="pen-titleline__title">Table of Contents</div><nav class="pen-titleline__turn"><button class="pen-titleline__arrow" aria-label="Previous page">&lt;</button><span class="pen-titleline__num">1</span><button class="pen-titleline__arrow" aria-label="Next page">&gt;</button></nav></header>` |
| `.pen-menubar`, `.pen-menu` | `<nav class="pen-menubar"><div class="pen-menubar__wrap"><button class="pen-menubar__btn" aria-expanded="false" aria-controls="m1">Document</button><ul class="pen-menu" id="m1" hidden><li><button class="pen-menu__item">Checkpoint</button></li><li><hr class="pen-menu__sep"></li><li><button class="pen-menu__item" disabled>Undo</button></li></ul></div></nav>` |
| `.pen-menu--inline` | `<ul class="pen-menu pen-menu--inline" role="menu">…</ul>` (menu or pop-up checklist drawn open in the flow, e.g. under its `.pen-popup-select`) |
| `.pen-menu__group`, `--multi` | `<ul class="pen-menu__group pen-menu__group--multi" role="group"><li><button class="pen-menu__check" aria-pressed="true"><span class="pen-menu__mark">✓</span><span class="pen-menu__bar"></span><span>Cork Margin</span></button></li></ul>` (omit `--multi` for one-of) |
| `.pen-tabs`, `.pen-tab` | `<div class="pen-tabs" role="tablist"><button class="pen-tab" role="tab" aria-selected="true" aria-controls="page-1">Contents</button></div>` |
| `.pen-workarea`, `.pen-page` | `<div class="pen-workarea"><div><section class="pen-page" id="page-1" role="tabpanel">…</section></div><aside class="pen-scrollmargin">…</aside></div>` |
| `.pen-scrollmargin` | `<aside class="pen-scrollmargin"><button class="pen-scrollmargin__arrow">▲</button><div class="pen-scrollmargin__track"><span class="pen-scrollmargin__thumb"></span></div><button class="pen-scrollmargin__arrow">▼</button></aside>` |
| `.pen-cork` | `<div class="pen-cork"><span class="pen-cork__label">Cork Margin:</span><button class="pen-cork__chip">Spring Rates</button></div>` |
| `.pen-bookshelf` | `<nav class="pen-bookshelf"><button class="pen-bookshelf__item"><span class="pen-bookshelf__icon"><svg class="pen-icon pen-icon--lg" viewBox="0 0 24 24">…</svg></span><span class="pen-bookshelf__label">Help</span></button></nav>` |
| `.pen-icon` | `<svg class="pen-icon" viewBox="0 0 16 16" aria-hidden="true"><path d="M2 3h4l2 2h6v8H2z"/></svg>` |
| `.pen-hero` (c) | `<div class="pen-hero"><div class="pen-hero__main"><h1 class="pen-hero__title">Brand</h1><p class="pen-hero__lead">…</p></div><aside class="pen-hero__facts"><h2 class="pen-hero__facts-title">Station Log</h2><dl class="pen-kv pen-kv--compact">…</dl></aside></div>` |
| `.pen-section`, `.pen-toc` | `<section class="pen-section"><h2 class="pen-section__title">Index</h2><ol class="pen-toc"><li class="pen-toc__item pen-toc__item--section"><button class="pen-toc__btn"><svg class="pen-icon">…</svg><span class="pen-toc__name">Services</span><span class="pen-toc__leader"></span><span class="pen-toc__page">2</span></button></li></ol></section>` (use `.pen-toc__item--doc` for indented documents) |
| `.pen-kv` (a) | `<dl class="pen-kv"><div class="pen-kv__row"><dt class="pen-kv__key">Friday:</dt><dd class="pen-kv__val">07:30 – 14:00</dd></div></dl>` (`--compact` in side cards) |
| `.pen-pricelist` (b) | `<ul class="pen-pricelist"><li class="pen-pricelist__item"><div class="pen-pricelist__head"><span class="pen-pricelist__name">Transect</span><span class="pen-pricelist__leader"></span><span class="pen-pricelist__price">$480</span></div><p class="pen-pricelist__desc">…</p></li></ul>` |
| `.pen-address` (d) | `<address class="pen-address"><span class="pen-address__name">Studio</span><span>950 Lagoon Drive</span><a class="pen-address__link" href="tel:+16505550194">+1 (650) 555-0194</a></address>` |
| `.pen-form`, `.pen-field-row` (e) | `<form class="pen-form" novalidate><p class="pen-form__legend"><span class="pen-req">*</span> Required field</p><div class="pen-field-row"><label class="pen-label" for="n">Name:<span class="pen-req" aria-hidden="true">*</span></label><div class="pen-field-col"><input class="pen-field" id="n" required aria-describedby="n-err" aria-invalid="true"><p class="pen-error" id="n-err">Enter a name.</p></div></div></form>` (add `.pen-field-row--top` for checklists and textareas) |
| `.pen-comb` | `<div class="pen-comb" role="group"><input class="pen-comb__cell" maxlength="1"><span class="pen-comb__sep">-</span><input class="pen-comb__cell" maxlength="1"></div>` |
| `.pen-popup-select` | `<span class="pen-popup-select"><select id="pkg"><option>Transect ($480)</option></select></span>` |
| `.pen-checklist` (f) | `<fieldset class="pen-checklist" aria-labelledby="lbl"><label class="pen-checklist__opt"><input type="radio" name="h" checked required><span class="pen-checklist__mark">✓</span><span class="pen-checklist__bar"></span><span class="pen-checklist__text">Salt Marsh</span></label></fieldset>` (`.pen-checklist--multi` + checkboxes for many-of) |
| `.pen-checkbox` | `<label class="pen-checkbox"><input type="checkbox"><span>Needs access permit</span></label>` |
| disabled choice | `<label class="pen-checkbox"><input type="checkbox" disabled><span>…</span></label>` or a disabled input in `.pen-checklist__opt`: text and bar turn `--pen-disabled` grey |
| `.pen-boxed-list`, `.pen-swatch` | `<div class="pen-boxed-list" role="group"><button class="pen-boxed-opt" aria-pressed="true"><span class="pen-swatch pen-swatch--25"></span><span>Salt Marsh</span></button></div>` (fills: `.pen-swatch--0`, `--25`, `.pen-swatch--50`, `.pen-swatch--100`) |
| `.pen-btn` variants | `<button class="pen-btn pen-btn--outline">Open Intake</button>` · `<button class="pen-btn pen-btn--square">Clear Form…</button>` · `<button class="pen-link-btn">Services &amp; Rates</button>` (inline in prose) |
| `.pen-btn.is-pressed` | `<button class="pen-btn is-pressed">Apply</button>` (inverted pressed state drawn statically, for docs) |
| `.pen-actions` | `<div class="pen-actions">…</div>` (right-aligned by default; add `.pen-actions--start` for left) |
| `.pen-cmdbar` | `<div class="pen-cmdbar pen-cmdbar--start"><button class="pen-btn">Apply</button><button class="pen-btn pen-btn--default">Apply&amp;Close</button><button class="pen-btn">Close</button></div>` (right by default; `--start`, `--center`) |
| `.pen-sheet` | `<dialog class="pen-sheet" aria-labelledby="t"><div class="pen-sheet__frame"><button class="pen-peel" aria-label="Close"></button><header class="pen-sheet__hdr"><span id="t">Survey</span><span aria-hidden="true">▸</span><button class="pen-sheet__cat">Display</button></header><div class="pen-sheet__body">…</div><div class="pen-cmdbar">…</div></div></dialog>` |
| `.pen-note` | `<dialog class="pen-note" aria-labelledby="nh"><div class="pen-note__frame"><header class="pen-note__hdr" id="nh">Note from Fieldnote…</header><p class="pen-note__msg">Confirm clearing the sheet.</p><div class="pen-cmdbar pen-cmdbar--center"><button class="pen-btn pen-btn--default">Clear</button><button class="pen-btn">Cancel</button></div></div></dialog>` |
| `.pen-table` | `<table class="pen-table"><thead><tr><th scope="col">Plot</th><th scope="col">Taxa</th></tr></thead><tbody>…</tbody></table>` (last column is right-aligned mono) |
| `.pen-gestures` | `<div class="pen-gestures"><button class="pen-gesture"><span class="pen-gesture__glyph">✓</span><span><span class="pen-gesture__name">Checkmark</span><span class="pen-gesture__desc">Option sheet</span></span></button></div>` |
| `.pen-footer` | `<footer class="pen-footer"><span>Studio · City</span><span>Inspired by GO PenPoint (1991)</span></footer>` |

### Content patterns

- **(a) Key–value rows (`.pen-kv`):** the sheet layout from p. 58. Bold `Label:` and value, both left-justified, on one baseline. They stack below `720px`.
- **(b) Price list (`.pen-pricelist`):** bold name, a dotted leader (as in the TOC), and the price in mono **at body size (`15px`)**, never caption size. The description sits below in `14px` grey. Items are separated by dotted rules.
- **(c) Hero (`.pen-hero`):** the `<h1>` lives in the page body, not in the Title Line. The lead text and outlined buttons are on the left, and a dotted, shadowed `.pen-hero__facts` card (hours, base) is on the right. Below `720px` it becomes one column with the facts card straight after the lead, before the Table of Contents.
- **(d) Address (`.pen-address`):** a semantic `<address>` in a dotted box on its own Contact page. `tel:` and `mailto:` links in mono show the full number or address, so it stays selectable.
- **(e) Required and errors:** a bold `*` after the label colon (`aria-hidden`), a native `required` attribute, and a `.pen-form__legend` line at the top. On error, set `aria-invalid="true"`, which gives the field a solid 2px baseline and a grey fill. Show a `.pen-error` (bold text, 3px black left bar, grey fill) linked by `aria-describedby`, then focus the first invalid field. There is no red: it stays monochrome.
- **(f) Option groups:** `.pen-checklist` and `.pen-checkbox` always add `20px` below themselves.
- **Footer:** a quiet `12px` grey line under a dotted rule, inside the notebook after the Cork Margin.

## Voice & copy

- **Capitalisation:** menu labels, menu commands, button labels, tab labels, sheet titles and form labels use **Title Case**: capitalise each word (p. 45). Page headings follow the same rule. Note messages, descriptions and body text use sentence case, in normal mixed case and never all caps for emphasis (p. 66).
- **Ellipsis rule:** add `…` only to **menu commands and buttons that open a sheet or note** (`Options…`, `About…`, `Clear Form…`). In-page links, tabs and page-turn controls never get one. The `Note from …` header ellipsis is part of PenPoint's note title idiom.
- **Verbs:** use verbs for menu commands where you can (p. 45). Standard Document menu wording is `Checkpoint`, `Revert`, `Print...`, `About...`.
- **Sheet buttons:** modeless sheets use `Apply`, `Apply&Close`, `Close`, in that order (p. 55). Modal sheets and notes use `<Command>` + `Cancel`, with **Cancel always on the right** (p. 56).
- **Notes:** start the title with `Note from <App>…`. Make the message one plain sentence in the user's terms, with no exclamation marks and no words like "abort". Label buttons with active verbs (`Delete`, `Clear`), **never `Yes`/`No`** (pp. 66–69).
- **Labels** in sheets are bold and end with a colon (`Habitat Zone:`).

## Interaction principles

- **Notebook, not desktop:** each section of the site is a page. You move between pages with tabs, the TOC page numbers or `< >`, not with stacked windows.
- **Tap-tap menus:** a tap opens a menu and a second tap picks a command, which also closes the menu. Tapping outside dismisses it, and other menu labels stay live so users can browse from menu to menu (p. 46).
- **Modeless by default:** option sheets leave the page live and apply settings to the selection. Keep modal notes for confirming destructive or irreversible actions (pp. 54, 69).
- **Show state with checklists:** a single dotted bar means pick one and a double bar means pick many. The checkmark sits outside the bar.
- **Disable, don't hide:** commands that can't run right now are shown greyed (p. 45).
- **Direct feedback:** press inverts to black right away. There are no animations or fades.
- **Gestures map to commands:** ✓ opens options, ✕ deletes, ^ inserts, and a flick turns the page. On the web, show these as labelled buttons and never rely on gestures alone.

## Adapting to a modern website

- **Web additions (bounded):** PenPoint had no hover. Here hover is limited to a dotted→solid outline, a light stipple, or inversion on menu rows, and it never moves layout. Keyboard users get a `2px` solid black `:focus-visible` outline offset by 2px. Fields are `16px` and tap targets are 28–36px tall.
- **Responsive:** below `720px` the right-edge tabs become a horizontal top strip, forms and key–value rows go to one column, and the hero facts move up under the lead. Nothing overflows at 390px. The notebook never uses viewport-height units, so it can be embedded in an iframe.
- **Accessibility:** use a real `role="tablist"`/`tab`/`tabpanel` with `aria-selected`, `aria-expanded` on menu labels, native `<dialog>`, `<fieldset>` checklists over hidden native inputs, and `aria-hidden` on decorative stipples, bars and glyphs. Ink on paper is 21:1 and disabled text stays ≥ 4.5:1. `prefers-reduced-motion` turns off smooth scrolling.
- **Dialog modality:** the guide's option sheets are modeless. The example opens them with `showModal()` for focus trapping, which is acceptable on the web, but keep `Apply` working without closing the sheet.
- **How much to apply:** it works best as a whole-site notebook for small studios, field services, archives and portfolios. For accents only, use the Title Line, Menu Line, dotted TOC leaders and tabs on a single panel.

## Common mistakes

| Mistake | Fix |
|---|---|
| Overlapping windows with title bars and close boxes | Build one **Notebook** page with a centred Title Line, `< n >` arrows and right-edge tabs |
| Raised grey pill buttons on the white page | Pills belong only on the stippled `.pen-cmdbar`. On paper use `--outline`, `--square` or `.pen-link-btn` |
| Solid rules and boxes everywhere | PenPoint rules are **dotted** hairlines, with a double dotted rule under the Menu Line |
| Soft blurred shadows, gradients, grey fills for depth | Use 1-bit stipples (`--pen-stipple-*`) and hard black offset shadows |
| Radio circles and checkbox squares in sheets | Use checklists: ✓ column + single (one-of) or double (many-of) dotted bar |
| Right-aligned labels, or values in a ragged column | Bold labels with colons, **both columns left-justified**, shared baseline |
| A pull-down menu bar with drop arrows and press-drag | Plain-text Menu Line labels with tap-tap menus; the open label sits on a 50% stipple |
| `Yes`/`No` or `OK` in notes, exclamation marks | Active verbs + `Cancel` on the right. Calm, sentence-case message |
| The Title Line marked up as the `<h1>` | The Title Line is a `<div>`; the `<h1>` is `.pen-hero__title` in the page body |
| Adding a red error colour | Keep it monochrome: solid baseline + grey fill + bold `.pen-error` with a black bar |

## Legal

This skill describes the style in its own words, based on GO Corporation's 1991 draft guide. Do not copy the guide's text or figures. Do not use GO or PenPoint logos, original icons or bitmap fonts; the glyphs in `example.html` are simple original SVGs, and IBM Plex is SIL OFL. Call your work "inspired by GO PenPoint (1991)" and never imply affiliation with or endorsement by GO Corporation or its successors. PenPoint and GO are trademarks of their respective owners.
