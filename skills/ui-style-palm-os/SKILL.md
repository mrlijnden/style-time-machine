---
name: ui-style-palm-os
description: Use when styling, theming or branding a website/app to look like Palm OS (PalmSource / PalmPilot / Tungsten, 2003) — e.g. "Palm OS style", "PalmPilot look", "PDA UI", "purple title tab", "dotted underline fields", "dotted selector triggers", "retro Palm interface".
---

# Palm OS (PalmSource, 2003)

## Overview

Palm OS is the iconic pen-first handheld interface codified in PalmSource's *Palm OS User Interface Guidelines* (February 2003). Instantly recognizable at a glance for its **stark white LCD canvas**, **deep indigo-violet (`#330199`) rounded-top-right title tab sitting on a continuous 2px rule**, **right-aligned `▾ Category` pop-up trigger**, **1px dotted-underline text fields**, **1px dotted-box selector triggers (`10/31/01`)**, **pixel-rounded 1px black command buttons (`OK`, `Cancel`, `Lookup`)**, **joined push-button mode strips**, and **3px `#330199`-framed modal dialogs with a white `ⓘ` tips button**.
Source: [Palm OS User Interface Guidelines (2003) on aresluna.org](https://aresluna.org/ui-style-guides/Palm%20OS/Palm%20OS%20User%20Interface%20Guidelines%20(2003).pdf).

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/palm-os/`). `tokens.css` imports Pixelify Sans from Google Fonts.
2. Load `tokens.css`, then `components.css`.
3. Put `class="palm"` on `<body>`. Default is the Color Palm OS 4/5 scheme (`#330199` indigo chrome, `#FFE840` yellow text selection); set `data-theme="mono"` on `<html>` for the classic monochrome/green-LCD PalmPilot scheme (Fig. 8.1, p. 160).
4. **Read `example.html` before building.** It shows the signature Form Title Tab + Category Trigger, List View, Stippled Week Schedule Grid, Push-Button Switcher Strip, Dotted-Underline Text Fields, Dotted Selector Triggers, Command Buttons, Hidden-by-default Pull-Down Menu with Graffiti shortcuts, and a 3px-bordered Modal Dialog with Tips `ⓘ`.

Files: `tokens.css` (`--palm-*`), `components.css`, `example.html`, `SOURCES.md`.

## Quick reference

| Token | Value | Note |
|---|---|---|
| LCD canvas / ink | `#FFFFFF` / `#000000` | stated & observed |
| System accent (Color OS) | `#330199` indigo-violet, `#FFFFFF` text on fill | sampled (`palm-os/1.png`, p. 161) |
| Field text selection | `#FFE840` yellow bg, `#000000` text | stated (p. 160–161) |
| Monochrome mode | `#E6EEE0` LCD / `#000000` title tab & selections | stated (p. 160, Fig. 8.1) |
| Fonts | 9pt regular / 9pt bold / 12pt regular / 12pt bold → **Pixelify Sans** | stated (p. 35) / substitute |
| Command buttons | `1px solid #000`, `border-radius: 6px`, white fill | observed (`palm-os/3.png`) |
| Text fields | `1px dotted #777` bottom line only (no box) | observed (`palm-os/1.png`, `2.png`) |
| Selector triggers | `1px dotted #000` closed rectangle around value | observed (`palm-os/1.png`) |
| Dialog frame | `3px solid #330199`, rounded top corners, solid `#330199` header | observed (`palm-os/1.png`, `2.png`) |

## Typography

- **Original:** Palm OS shipped four bitmap system fonts: **9pt regular** (contents inside buttons, pop-up triggers, selector triggers, and lists), **9pt bold** (field labels with colons, form titles, dialog headers), **12pt regular**, and **12pt bold** (large headings) (pp. 35–36).
- **Web substitute:** **Pixelify Sans** (400 regular, 700 bold, OFL). Keep the strict two-weight discipline (Regular for values/controls, Bold for titles and labels).

## Colour

| Role | Color Palm OS (default) | Monochrome PalmPilot (`data-theme="mono"`) |
|---|---|---|
| Canvas | `#FFFFFF` | `#D7E2CE` (classic passive LCD) |
| Ink | `#000000` | `#111611` |
| Form title tab & 2px rule | `#330199` bg, `#FFFFFF` bold text | `#111611` bg, `#D7E2CE` bold text |
| Dialog frame (3px) & header | `#330199` | `#111611` |
| Selected object / push button | `#330199` bg, `#FFFFFF` text | `#111611` bg, `#D7E2CE` text |
| Selected text in field | `#FFE840` bg, `#000000` text | `#111611` bg, `#D7E2CE` text |
| Dotted field underline / grid | `#777777` | `#445044` |

- **No gradients, no blurred drop shadows, no bevels.** Palm OS is crisp flat pixel linework — even on color devices, buttons stay 1px black outlines on white.

## Layout & spacing

- **Title Tab Bar:** Every screen starts with the top-left `.palm-tabbar` — a `#330199` tab with rounded top-right corner carrying the bold white title (`h1`), resting on a 2px `#330199` rule across the full width, with the category trigger (`▾ All`) or date arrows (`◀ Week 50 ▶`) right-aligned above the rule.
- **Form Layout:** Right-aligned **bold** labels ending in colons (`Loaned To:`, `Date:`, `Due Back:`) directly left of dotted-underline fields or dotted-border selector triggers; command buttons (`OK`, `Cancel`, `Lookup`) sit in a clean row along the bottom-left.
- **Responsive:** Centered PDA-crisp frame (`max-width: 760px`) on desktop, full-bleed on phones.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Screen frame | Crisp white LCD with 2px `#330199` or 1px `#000` edge | — | `.palm-screen` |
| Form Title Tab Bar | `#330199` rounded-top-right tab + 2px full-width bottom rule + right trigger | tap title opens Menu | `.palm-tabbar`, `__tab`, `__right`, `.palm-trigger` |
| Command Button | `1px solid #000`, `6px` rounded corners, white fill, regular weight | active/pressed = `#330199` fill, white text | `.palm-btn`, `.palm-buttons` |
| Push Button Strip | Joined 1px `#000` square cells (`All \| Print \| Web`) | active = `#330199` fill, white text | `.palm-pushgroup`, `.palm-push` |
| Dotted-Underline Text Field | Zero border except `1px dotted #777` baseline; multi-line ruled lines | `::selection` = `#FFE840` yellow | `.palm-field`, `.palm-field--ruled`, `.palm-formrow`, `.palm-label` |
| Dotted Selector Trigger | Clickable value inside `1px dotted #000` box (`10/31/01`, `€900`) | active invert `#330199` | `.palm-selector` |
| Checkbox | 14px crisp `1px solid #000` square | checked bold check | `.palm-check`, `.palm-option` |
| Two-Column List | Clean crisp rows (title left, author/price right) | selected = `#330199` fill, white text | `.palm-list`, `__item`, `__left`, `__right` |
| Stippled Schedule Grid | Crisp grey column grid + dotted hour rows + 1-bit checkerboard blocks | bold current day | `.palm-week`, `__head`, `__grid`, `__block` |
| Modal Dialog (`3px` frame) | `3px solid #330199` rounded-top box, `#330199` title band, optional `ⓘ` Tips icon | `::backdrop` scrim | `.palm-dialog`, `__hdr`, `__title`, `__tips`, `__body` |
| Pull-Down Menu Bar | Hidden-by-default top menu with crisp 1px border & right-aligned `/X` Graffiti shortcuts | hover/focus `#330199` | `.palm-menu` (`<dialog>`), `__item`, `__shortcut` |

### Markup cheatsheet (public API)

| Class | Minimal markup |
|---|---|
| `.palm` | `<body class="palm">` (optional `data-theme="mono"` on `<html>`) |
| `.palm-tabbar` | `<header class="palm-tabbar"><h1 class="palm-tabbar__tab">Jane Doe</h1><div class="palm-tabbar__right"><button class="palm-trigger">▾ All</button></div></header>` |
| `.palm-btn`, `.palm-buttons` | `<div class="palm-buttons"><button class="palm-btn">OK</button><button class="palm-btn">Cancel</button></div>` |
| `.palm-pushgroup`, `.palm-push` | `<div class="palm-pushgroup"><button class="palm-push" aria-pressed="true">All</button><button class="palm-push" aria-pressed="false">Books</button></div>` |
| `.palm-formrow`, `.palm-label`, `.palm-field` | `<div class="palm-formrow"><label class="palm-label" for="n">Name:</label><input class="palm-field" id="n"></div>` |
| `.palm-selector` | `<button class="palm-selector" type="button">10/31/01</button>` |
| `.palm-list` | `<ul class="palm-list"><li><button class="palm-list__item" aria-selected="true"><span>Long Summer</span><span>€1,600</span></button></li></ul>` |
| `.palm-btn.is-active`, `:disabled` | `<button class="palm-btn is-active">OK</button>` (pressed = indigo) · `<button class="palm-btn" disabled>Beam</button>` |
| `.palm-trigger` | `<button class="palm-trigger" aria-haspopup="listbox">▾ All</button>` (pop-up trigger: triangle + value, no box) |
| `.palm-popuplist`, `__item` | `<ul class="palm-popuplist" role="listbox"><li class="palm-popuplist__item" role="option" aria-selected="true">Business</li></ul>` (open pop-up list, current item inverted) |
| `.palm-required`, `.palm-error` | `<label class="palm-label" for="e">Email:<span class="palm-required" aria-hidden="true">*</span></label><input class="palm-field" id="e" required aria-invalid="true" aria-describedby="e-err"><p class="palm-error" id="e-err">Enter name@example.com.</p>` |
| `.palm-field--ruled` | `<textarea class="palm-field palm-field--ruled" rows="3"></textarea>` (ruled note lines; any `textarea.palm-field` gets them too) |
| `.palm-option`, `.palm-check` | `<label class="palm-option"><input class="palm-check" type="checkbox" checked> Private</label>` (`:disabled` = grey) |
| `.palm-slider` | `<input class="palm-slider" type="range" min="0" max="10" value="6" aria-label="Volume">` |
| `.palm-scroll` | `<div class="palm-scroll" style="max-height:120px">…</div>` (7px bar: thin track line, black thumb, arrow buttons) |
| `.palm-subtab`, `__title`, `__meta` | `<div class="palm-subtab"><h2 class="palm-subtab__title">Rates</h2><span class="palm-subtab__meta">EUR</span></div>` |
| `.palm-list__item`, `__price` | `<button class="palm-list__item"><span>Book Cover</span><span>Front, spine</span><span class="palm-list__price">€1,600</span></button>` |
| `.palm-week`, `__days`, `__day.is-today`, `__grid`, `__time`, `__cell`, `__block` | `<div class="palm-week"><div class="palm-week__days"><span></span><span class="palm-week__day is-today">W</span>…</div><div class="palm-week__grid"><span class="palm-week__time">9:00</span><span class="palm-week__cell"><span class="palm-week__block"></span></span>…</div></div>` |
| `.palm-dialog__alert`, `__icon`, `__msg` | `<div class="palm-dialog__body palm-dialog__alert"><svg class="palm-dialog__icon">…</svg><p class="palm-dialog__msg">Delete this memo?</p><div class="palm-buttons">…</div></div>` (icon left, buttons bottom-left) |
| `.palm-menu`, `__list`, `__item`, `__shortcut`, `__sep` | `<dialog class="palm-menu"><ul class="palm-menu__list"><li><button class="palm-menu__item">Delete Item…<span class="palm-menu__shortcut">/D</span></button></li><li class="palm-menu__sep" role="separator"></li></ul></dialog>` |
| `.palm-menubar`, `__title`, `.palm-menu--static` | `<ul class="palm-menubar"><li><button class="palm-menubar__title" aria-expanded="true">Record</button></li></ul><div class="palm-menu palm-menu--static">…</div>` (menu bar + menu drawn in flow) |
| `.palm-launcher`, `__app`, `.palm-icon` | `<ul class="palm-launcher"><li><a class="palm-launcher__app" href="#"><svg class="palm-icon">…</svg><span>Memo Pad</span></a></li></ul>` (Application Launcher icon grid) |
| `.palm-kv` | `<dl class="palm-kv"><div><dt>Mon–Thu:</dt><dd>9:00–17:00</dd></div></dl>` (bold label, value right, dotted rule) |
| `.palm-hero`, `__main`, `__headline`, `__lede`, `__aside` | `<section class="palm-hero"><div class="palm-hero__main"><p class="palm-hero__headline">…</p><p class="palm-hero__lede">…</p></div><aside class="palm-hero__aside">…</aside></section>` |
| `.palm-address`, `.palm-footer`, `.palm-screen`, `.palm-form`, `.palm-skip` | `<address class="palm-address">Oudegracht 1<br><a href="tel:+31301234567">+31 30 123 4567</a></address>` · `<footer class="palm-footer">…</footer>` |
| `.palm-dialog` | `<dialog class="palm-dialog"><header class="palm-dialog__hdr"><h2 class="palm-dialog__title">Loan Book</h2><button class="palm-dialog__tips" aria-label="Tips">i</button></header><div class="palm-dialog__body">…</div></dialog>` |

## Voice & copy

- **Brief & immediate:** PDA screens are tiny; every label is 1–2 words (`Loaned To:`, `Due Back:`, `Lookup`, `Done`, `Go To`).
- **Buttons vs menus (Ch. 4):** Put frequent, safe actions on Command Buttons (`OK`, `New`, `Done`); tuck destructive actions (`Delete…`, `Purge…`) inside the pull-down Menu so users never tap them accidentally.
- **No tooltips on icon buttons:** Palm OS has no pointer hover — always pair unfamiliar actions with explicit text labels (p. 36).

## Interaction principles

- **Pen-first clarity:** Zero hover dependence; every interactive object has an unambiguous boundary (solid rounded box = button, dotted box = selector trigger, dotted baseline = editable text, downward triangle = pop-up list).
- **Hidden menus:** Keep chrome minimal by keeping menus hidden until tapped in the title bar.
- **Immediate saves:** Changes in main forms apply immediately; dialogs (`OK` / `Cancel`) isolate transactional edits.

## Adapting to a modern website

- **Responsive:** Two-column Palm screen pairs stack below `640px`; dotted fields and selector triggers scale to ≥ `34px` tap targets.
- **Accessibility:** `#330199` on `#FFFFFF` achieves 12.8:1 (AAA); `#000` on `#FFE840` achieves 16.9:1 (AAA). All triggers and push buttons use semantic `<button>` / `<select>` / `<dialog>` elements.

## Common mistakes

| Mistake | Fix |
|---|---|
| Using solid boxed input fields | Palm OS text fields use **1px dotted underlines** (`border-bottom: 1px dotted #777`) |
| Using solid outlines on date/value triggers | Selector triggers use a **1px dotted black rectangle** (`border: 1px dotted #000`) |
| Putting a full-width solid header bar on main forms | Main forms use a **top-left rounded tab** on a **2px rule**; only modal dialogs use a full-width solid `#330199` bar |
| Using blue (`#0000FF`) or purple gradients | Exact Palm OS color scheme is flat `#330199` with `#FFE840` yellow text selection |
| Using bold text inside buttons | Guide p. 35: **9pt regular** inside buttons/controls, **9pt bold** for labels and titles |

## Legal

Paraphrase the guidelines; do not paste text or use Palm logos or Graffiti trademarks as branding. Pixelify Sans is licensed under the SIL Open Font License. Describe results as "inspired by Palm OS (2003)" and never imply affiliation with PalmSource or ACCESS.
