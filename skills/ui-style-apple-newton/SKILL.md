---
name: ui-style-apple-newton
description: Use when styling, theming or branding a website/app to look like Apple Newton 2.0 (MessagePad, 1996) — e.g. "Apple Newton style", "Newton OS 2.0 look", "MessagePad UI", "Newton slip", "matte checkerboard border", "airmail routing slip", "wavy alert box", "diamond picker", "bottom-right close box", "retro PDA interface".
---

# Apple Newton 2.0 (Apple, 1996)

## Overview

Apple Newton 2.0 is the pen-first handheld interface codified in Apple Computer's *Newton 2.0 User Interface Guidelines* (1996). Its unmistakable look pairs a **razor-sharp 1-bit monochrome canvas** (`#FFFFFF` / `#000000` with 50% checkerboard dither) with **four semantic container borders** (checkerboard matte borders with top drag notches for movable slips, 45° airmail-striped borders for routing slips, wavy borders for alerts, plain borders for pickers), a **solid black top bar with a white rounded folder-tab cutout (`◆`)**, **dotted writing baselines with Casual hand-printed user values**, **dotted checkboxes and dotted-to-solid radio buttons**, **bottom-anchored status bars**, and Newton's signature **bottom-right square Close box (`×`)**. Source: [Newton 2.0 User Interface Guidelines (1996) on aresluna.org](https://aresluna.org/ui-style-guides/Apple%20Newton/Newton%202.0%20User%20Interface%20Guidelines%20(1996).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/apple-newton/`). `tokens.css` loads IBM Plex Sans, Kalam, and IBM Plex Mono from Google Fonts.
2. Link `tokens.css` first, then `components.css`.
3. Put `class="newton"` on `<body>` and wrap the handheld viewport in `<div class="newton-shell"><div class="newton-screen">…</div></div>`. Default is the 1-bit monochrome HIG scheme (`color-scheme: light`); add `data-theme="lcd"` on `<html>` for the passive greenish-grey MessagePad 120/130 LCD tint.
4. **Read `example.html` for markup patterns before building.** It demonstrates the Folder Tab bar, Index Tabs, Separator Bars, Overview toggle, Matte Slips, Striped Airmail Routing Slip, Wavy Notification Alert, Dotted-Baseline Form with validation, and Bottom Status Bar + Universal Scroll/Overview bar.

Files: `tokens.css` (`--newton-*`), `components.css` (`.newton-*`), `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Basis |
|---|---|---|
| `--newton-bg` / `--newton-ink` | `#ffffff` / `#000000` | stated & observed (p. 2-9, `1..7.png`) |
| `--newton-gray` (50% dither) | `#808080` visual midpoint (`--newton-pattern-matte`) | observed (`1.png`, `4.png`, p. 2-6) |
| LCD theme (`data-theme="lcd"`) | `#c8d0c4` screen / `#111711` ink | adapted (MessagePad 120/130 LCD) |
| `--newton-font-system` | `IBM Plex Sans` (400, 600, 700) | substitute for 9/10pt System (Espy Sans) |
| `--newton-font-casual` | `Kalam` (400, 700) | substitute for 10/12pt Casual user text |
| `--newton-font-mono` | `IBM Plex Mono` (400, 600) | adapted for dimensions, fees, coordinates |
| `--newton-border-std` / `--newton-radius-btn` | `2px` / `5px` | stated (pp. 2-6, 2-11, 3-3) |
| `--newton-border-matte` | `6px` checkerboard band (orig. 5px + 1px inset) | stated → adapted (p. 2-6) |
| `--newton-gap-btn` / `--newton-gap-edge` | `6px` / `8px` (orig. 3px / 4px scaled 2×) | stated → adapted (p. 3-13, A-2) |
| `--newton-btn-h` / `--newton-close-lg` | `28px` / `28px` (`--newton-close-sm`: `20px`) | stated → adapted (pp. 3-3, 3-14) |

## Typography

- **Original (p. A-4, p. 2-5, p. 3-3):** Newton divides voice strictly by typeface. The **system and application voice** uses **System font bold** (Espy Sans / Simple) at **9pt** (text buttons, separator bar titles, labels) and **10pt** (view titles, main labels). **User-editable values and notes** use **Casual** at **10pt and 12pt** (a bold, friendly hand-printed face that distinguishes user data from fixed chrome).
- **Web substitutes (freely licensed OFL):**
  - **System UI:** `IBM Plex Sans` — `700` bold for view titles (`15px`), buttons and labels (`13px`), folder tabs, and headings; `400`/`600` for descriptions and picker items.
  - **User-editable content & notes:** `Kalam` (`400`, `700`) at `18px` on a `28px` dotted baseline pitch for notepad entries, text inputs, and routing values.
  - **Tabular data & prices:** `IBM Plex Mono` (`400`, `600`) for fee amounts, timestamps, and architectural measurements.
- Never load or instruct embedding Apple's proprietary Espy Sans, Casual, or Geneva fonts.

## Colour

| Role | 1-bit HIG Default | Passive LCD (`data-theme="lcd"`) |
|---|---|---|
| Outer desk mat | `#d9ddd7` | `#8d9788` |
| View fill / canvas | `#ffffff` | `#c8d0c4` |
| Ink / borders / active fill | `#000000` | `#111711` |
| Secondary metadata | `#4a4a4a` | `#2f3a2f` |
| 50% matte dither midpoint | `#808080` (`conic-gradient`) | `#6f7a6c` |
| Inverted selection / tap state | `#000000` bg, `#ffffff` ink | `#111711` bg, `#c8d0c4` ink |

- **No bevels, no gradients, no decorative drop shadows.** Page 2-8 (Fig. 2-8) explicitly forbids drop shadows that imitate desktop PCs. The single structural shadow allowed is the thin stippled seam separating a Routing Slip's airmail envelope from its lower slide-out options panel.
- All borders and state shifts communicate through pure 1-bit line weight, 50% checkerboard dither, diagonal stripes, wavy strokes, and solid black inversion.

## Layout & spacing

- **Handheld column (`phone: true`):** Centered `440px` MessagePad frame (`--newton-screen-w`) on desktop; full-bleed edge-to-edge below `480px`.
- **Vertical ergonomics (p. 1-11):** Keep descriptors and folder tabs at the **top**, user data and writing baselines in the **middle**, and primary tappable controls on the **bottom status bar** so a hand holding a pen never obscures content.
- **Original MessagePad metrics scaled ~2× for web legibility:**
  - Text button height: `13px` inner + `2px` border (p. 3-3) → `28px` web tap target.
  - Gap between adjacent buttons: `3px` (min `2px`, p. 3-13) → `6px` (`--newton-gap-btn`).
  - Margin from view border: `4px` (p. 3-13) → `8px` (`--newton-gap-edge`).
  - Status bar rule: `2px` thick solid line inset from both edges (p. 2-11), running horizontally behind the anchored buttons.
  - Button grouping (p. 3-12): Place content/appearance controls (`i`, `◆ New`, `◆ Show`) on the **bottom-left** and action/control buttons (Filing, Action, Close box `×`) on the **bottom-right**, separated by open space.
  - Option groups: Enforce `14px` (`--newton-gap-option-group`) below every checkbox or radio cluster before the next field.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Handheld screen | `2px` rounded container (`440px` max on desktop, full-bleed mobile) | — | `.newton-shell`, `.newton-screen`, `.newton-main` |
| Top Folder Tab Bar | Solid black bar, white clock left, white rounded-top cutout `◆ Folder` right | active/open = inverted white-on-black | `.newton-topbar`, `__clock`, `.newton-folder-tab` |
| Underlined View Title | Centered bold text + optional ≤14px icon + triple underline (1px + gap + 3px) | static (never clickable, p. 2-5) | `.newton-title-wrap`, `.newton-title`, `__icon` |
| Separator Bar | Item Info icon + bold title + `3px` black rule + folder tag + Filing & Action icons | icon tap inverts | `.newton-sep`, `__left`, `__icon`, `__title`, `__rule`, `__folder`, `__actions` |
| Movable Matte Slip | `6px` 50% checkerboard border, `1px` outer/inner frames, top-center white drag notch | `<dialog>` stippled backdrop | `.newton-slip`, `__handle`, `__inner`, `__footer`, `.newton-dialog` |
| Plain Stationary Panel | `2px` solid black rounded rectangle, white fill | — | `.newton-panel` |
| Routing Slip | Square-corner 45° airmail stripe envelope + postage stamp + seam shadow + slide-out panel | `<dialog>` modal | `.newton-routing`, `__env`, `__env-inner`, `__top`, `__sender`, `__stamp`, `__stamp-box`, `__recipient`, `__seam`, `__panel` |
| Wavy Alert Box | Heavy scalloped wavy black border, circled `i` top-left, Close box (notification) or OK/Cancel (confirmation) | `<dialog>` modal | `.newton-alert`, `__hdr`, `__info`, `__body`, `__actions` |
| Text / Picture Button | `2px` solid rounded pill, bold 9pt System text; `◆` prefix for picker buttons | hover underline; pressed/open = black invert; disabled = dotted grey | `.newton-btn`, `--picker`, `--icon`, `--primary`, `.newton-btnrow`, `--start` |
| Close Box | Bottom-right square `×`; regular (`20px`, alone) vs large (`28px`, beside buttons/status bar) | pressed = black invert | `.newton-close`, `.newton-close--lg` |
| List Picker & Trigger | `◆` bold label or button opening `2px` rounded list; `✓` marks active value; dotted group rules (solid = storage) | trigger stays inverted while open; row hover/focus inverts | `.newton-picker-anchor`, `.newton-plabel`, `.newton-picker`, `--down`, `--down-left`, `--up`, `--up-right`, `__item`, `__check`, `__sep`, `--solid` |
| Dotted Text & Date Field | `1.5px` dotted baseline (`input`, `date`, `time`, `datetime-local`, `select`); ruled dotted `textarea` | focus = solid `2px` rule; invalid = `2px` solid + inline error | `.newton-form`, `.newton-field`, `--inline`, `__label`, `.newton-input`, `.newton-select`, `.newton-textarea`, `.newton-field__error` |
| Checkbox & Radio | Dotted square + bold `✓` (checkbox); dotted circle → solid black circle (radio) | focus ring `2px` solid | `.newton-option-group`, `__legend`, `.newton-option-row`, `.newton-check`, `__input`, `.newton-radio`, `__input` |
| Slider & Progress | Black filled left + dotted right + hollow diamond knob; barber-pole diagonal stripe progress | focus ring | `.newton-slider-wrap`, `.newton-slider`, `__scale`, `.newton-progress` |
| Index Tabs | Overlapping rounded-top folder tabs on `2px` baseline | active = solid black fill, white text | `.newton-tabs`, `.newton-tab` |
| Overview & Table | Checkbox column + vertical divider + single-line title + timestamp/folder; dotted-row table | selected row inverts solid black | `.newton-overview`, `__row`, `__checkcol`, `__item`, `__title`, `__meta`, `.newton-table`, `.newton-scroll` |
| Extras Drawer icons | `<ul class="newton-extras" role="listbox"><li><button class="newton-extras__item" role="option" aria-selected="true"><svg class="newton-extras__icon" viewBox="0 0 32 32">…</svg><span class="newton-extras__label">Notes</span></button></li></ul>` (1-bit 32px icon over label; selected label inverts) |
| Disabled options & picker items | `<label class="newton-check"><input type="checkbox" class="newton-check__input" disabled>Archive</label>` / `<button class="newton-picker__item" disabled>…</button>` (dotted grey, still visible) |
| Status & Hardware Bars | Sticky bottom `2px` rule anchoring left/right button groups + below-screen `▲` `●` `▼` bar | `●` pressed shows inverted ring | `.newton-statusbar`, `__group`, `.newton-hwbar`, `__btn`, `__overview`, `__label` |

### Heading & Title-Bar Rule

The main view's site or document title inside `.newton-hero__heading` is the **single `<h1>`** on the page. Top Folder Tab buttons (`.newton-folder-tab`) and clock text (`.newton-topbar__clock`) are navigation/status chrome—never headings. Separator bar item titles (`.newton-sep__title`) and slip titles (`.newton-title`) use `<h2>`.

### Content Patterns & Markup Cheatsheet

Every prefixed class used in `example.html` is listed below. Button rows (`.newton-btnrow`) are **right-aligned by default** (matching Newton's bottom-right action placement); add `.newton-btnrow--start` for left alignment.

| Pattern / Class | Minimal markup |
|---|---|
| Shell & Topbar | `<body class="newton"><div class="newton-shell"><div class="newton-screen"><header class="newton-topbar"><span class="newton-topbar__clock">10:15 Tue 3/19</span><button class="newton-folder-tab">All Surveys</button></header>…</div></div></body>` |
| **(c) Hero + Side Facts** | `<section class="newton-hero"><div class="newton-hero__main"><h1 class="newton-hero__heading">Studio Name</h1><p class="newton-hero__sub">Tagline…</p></div><aside class="newton-hero__facts"><dl class="newton-kv">…</dl></aside></section>` (stacks facts right after headline before body sections on mobile; add `--split` for wide desktop two-column) |
| **(a) Key–Value Rows** | `<dl class="newton-kv"><div class="newton-kv__row"><dt class="newton-kv__key">Field hours</dt><dd class="newton-kv__val">Mon–Fri, 08:00–17:30</dd></div></dl>` |
| **(b) Price List** | `<ul class="newton-prices"><li class="newton-prices__row"><div class="newton-prices__info"><span class="newton-prices__name">Measured Plan</span><span class="newton-prices__desc">Laser survey and CAD.</span></div><span class="newton-prices__amount">$1,250</span></li></ul>` |
| **(d) Address & Footer** | `<address class="newton-address"><span class="newton-address__name">Studio</span><span>418 Waverley St</span><a class="newton-address__link" href="tel:+16505550148">+1 (650) 555-0148</a><a class="newton-address__link" href="mailto:desk@example.com">desk@example.com</a></address><footer class="newton-footer"><span>…</span></footer>` |
| **(e) Required & Validation** | `<p class="newton-legend"><span class="newton-required">*</span> Required field</p><div class="newton-field newton-field--inline"><label class="newton-field__label" for="o">Owner name<span class="newton-required">*</span></label><input class="newton-input" id="o" required aria-invalid="true" aria-describedby="eo"><span class="newton-field__error" id="eo" role="alert">Enter owner name.</span></div>` |
| **(f) Option Groups** | `<fieldset class="newton-option-group"><legend class="newton-option-group__legend">Site Access</legend><div class="newton-option-row"><label class="newton-radio"><input type="radio" class="newton-radio__input" name="a" checked>Owner Present</label></div></fieldset>` |
| Separator Bar & Note | `<div class="newton-sep"><div class="newton-sep__left"><button class="newton-sep__icon">…</button><h2 class="newton-sep__title">Title</h2></div><span class="newton-sep__rule"></span><span class="newton-sep__folder">Folder</span><div class="newton-sep__actions">…</div></div><div class="newton-note"><p>…</p></div>` |
| Matte Slip Dialog | `<dialog class="newton-dialog"><div class="newton-slip"><div class="newton-slip__handle"></div><div class="newton-slip__inner"><div class="newton-title-wrap"><h2 class="newton-title">Info</h2></div>…<div class="newton-slip__footer"><button class="newton-close">×</button></div></div></div></dialog>` |
| Routing Slip Dialog | `<dialog class="newton-dialog"><div class="newton-routing"><div class="newton-routing__env"><div class="newton-routing__env-inner">…</div></div><div class="newton-routing__seam"></div><div class="newton-routing__panel">…</div></div></dialog>` |
| Wavy Alert Dialog | `<dialog class="newton-dialog"><div class="newton-alert"><div class="newton-alert__hdr"><span class="newton-alert__info">i</span><span>Title</span></div><p class="newton-alert__body">Message.</p><div class="newton-alert__actions"><button class="newton-close">×</button></div></div></dialog>` |
| Status & Hardware Bars | `<div class="newton-statusbar"><div class="newton-statusbar__group"><button class="newton-btn newton-btn--icon">i</button><button class="newton-btn newton-btn--picker">New</button></div><div class="newton-statusbar__group"><button class="newton-close newton-close--lg">×</button></div></div><div class="newton-hwbar"><button class="newton-hwbar__btn">▲</button><button class="newton-hwbar__overview">●</button><button class="newton-hwbar__btn">▼</button></div>` |

## Voice & copy

- **Capitalization (explicit scope, p. A-3):**
  - *Book-title case:* View titles, text button names, radio button labels, and radio cluster headings (`Survey & Drafting Fees`, `Owner Present`, `Site Access`).
  - *Sentence case:* Checkboxes, form field labels, picker items, and prose sentences (`Measured plan`, `Owner name`, `Courtyard addition`).
- **Ellipsis rule (explicit scope, p. A-4, p. 3-4, p. 4-3):**
  - **Never** put ellipses (`…` or `...`) on buttons, picker triggers, or picker items—even when they open a slip.
  - **Do** use three periods (`...`) at the end of status-slip progress text (`Searching in Notes...`) and to truncate overflowing lines in Overview lists.
- **No trailing colons (p. A-4, p. 2-5, p. 3-18):** Never end titles, headings, cluster labels, or field labels with a colon (`:`).
- **Action verbs over vague affirmatives (p. 3-4–3-5):** Name take-action buttons with a specific verb (`Send`, `File`, `Schedule`), paired with a large Close box (`×`) meaning Cancel. Reserve `OK` + `Cancel` exclusively for modal Confirmation Alerts with grave, irreversible consequences (which omit the Close box, p. 2-19).
- **Plain-language alerts (p. 2-18):** Name the affected view or action directly without system jargon, and tell the user how to resolve it.

## Interaction principles

1. **Tap before writing (p. A-1, p. 6-3):** Offer diamond pickers, radio buttons, checkboxes, and sliders so mobile users rarely have to type repetitive values.
2. **Bottom-anchored controls (p. 1-11):** Place global actions in the bottom status bar and item-specific actions on each item's separator bar.
3. **One unambiguous dismissal model (p. 2-16):** In data-editing slips without a take-action button, the bottom-right Close box saves and puts the slip away; alongside a take-action verb button, it cancels without acting.
4. **Keep picker sources visible (p. 4-8):** Anchor pop-up pickers beside or above their trigger and keep the trigger inverted solid black while the picker is open.
5. **Forest and trees (p. 2-44):** Support switching cleanly between full Detail sheets and a dense single-line Overview list via the round Overview control.
6. **Semantic borders (pp. 2-6–2-8):** Reserve matte borders for movable slips, airmail stripes for routing/sending, and wavy borders strictly for alerts requiring acknowledgement.
7. **Screen-size adaptability (p. 1-12):** Reflow cleanly across portrait handhelds and wider desktop screens without clipping controls.

## Adapting to a modern website

- **Responsive:** The `440px` MessagePad frame sits centered on a soft mat on desktop and expands full-bleed on phones (`≤ 480px`), keeping the sticky bottom status bar reachable with a thumb.
- **Web additions (bounded):** Original Newton had no pointer hover and relied on pen-down inversion; on the web, add a restrained underline on button hover and high-contrast `2px` `:focus-visible` outlines on every control while preserving instant solid-black `:active` inversion.
- **Accessibility:** Pure `#000000` on `#FFFFFF` gives 21:1 contrast (and `#111711` on `#C8D0C4` exceeds 11:1 AAA). Use native `<dialog>`, `<button>`, `<fieldset>`/`<legend>`, `<address>`, `aria-expanded`, `aria-invalid`, and `aria-describedby`. Respect `prefers-reduced-motion: reduce`.
- **Scope:** Ideal for an entire focused studio, field-notes, or utility site, or applied to a single interactive notepad widget.

## Common mistakes

| Mistake | Fix |
|---|---|
| Adding drop shadows to slips or pickers | Forbidden by p. 2-8 (Fig. 2-8); use matte, plain, airmail, or wavy borders instead |
| Putting the Close box (`×`) in the top-left or top-right | Newton always puts the Close box in the **bottom-right corner** (p. 3-15) |
| Putting colons on field labels or ellipses on buttons | Omit colons on all titles/labels and omit `...` on buttons & picker items (p. A-4) |
| Using `Cancel` beside a Close box on action slips | Pair a specific verb button (`File`, `Send`) with a large Close box (`×`), never `Cancel` + `×` (p. 2-16) |
| Using solid square checkboxes or boxed text inputs | Checkboxes are **dotted squares** (`✓`), radios are **dotted circles → solid black**, and inputs sit on **dotted baselines** |
| Using a regular small Close box on the status bar | Match button height with `.newton-close--lg` whenever adjacent to buttons (p. 3-15) |

## Legal

Paraphrase the guidelines in your own words; do not reproduce passages verbatim or use Apple's Newton lightbulb logo, MessagePad trademarks, or proprietary fonts (Espy Sans, Casual, Geneva). IBM Plex Sans, Kalam, and IBM Plex Mono are freely licensed under the SIL Open Font License. Describe finished work as "inspired by Apple Newton 2.0 (1996)" and never imply affiliation with or endorsement by Apple Inc.
