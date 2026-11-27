---
name: ui-style-surface-2008
description: Use when styling, theming or branding a website/app to look like the Microsoft Surface tabletop (Surface User Experience Guidelines 1.0, 2008) — e.g. "Surface table look", "Microsoft Surface 1.0 style", "PixelSense / tabletop UI", "ScatterView cards", "access points in the corners", "magenta Launcher ribbon", "NUI multi-touch table", "retro 2008 touch-table look".
---

# Microsoft Surface tabletop (Surface UX Guidelines 1.0, 2008)

## Overview

The 2008 Surface was a coffee-table computer you used from all four sides. Its look is a **dark, evenly lit, finely grained stage** on which content lies as **freely rotated ScatterView items** (white-bordered photos, Concierge-style cards with coloured swooshed header bands), a **glossy quarter-disc Access Point in every corner**, a **black-and-magenta Launcher ribbon**, and soft grey SDK controls whose pressed state is a **white face with a glowing halo**. Every touch is acknowledged; touched objects **grow slightly and float up** with a bigger shadow, then settle back after 0.4 s.
Source: [Microsoft Surface User Experience Guidelines 1.0 (June 2008)](https://aresluna.org/ui-style-guides/Surface/Microsoft%20Surface%20User%20Experience%20Guidelines%20(2008,%201.0).pdf) on aresluna.org.

## Setup

1. Copy `tokens.css` and `components.css` into their own folder (e.g. `css/surface/`); every style skill uses these file names.
2. Link `tokens.css` first, then `components.css`. `tokens.css` imports **Open Sans** from Google Fonts as the Segoe UI fallback.
3. Put `class="srf"` on `<body>` and wrap the page in `<div class="srf-table">`. The default is the dark tabletop (`color-scheme: dark`). Add `data-theme="sdk"` on `<html>` for the neutral grey `#767c82` stage used in the guide's control tables.
4. Add the four `.srf-access` buttons (they open the Launcher), then lay content out as `.srf-item` elements with `style="--srf-angle:-3deg; --srf-angle-m:-1deg"`.
5. **Read `example.html` before building.** It has the drag-and-rotate script, the ring-light shadow code, the contact halos, the Launcher, the Stack/Scroller toggle, the notification and the two-choice session dialog.

## Quick reference

| Token | Value | Note |
|---|---|---|
| `--srf-stage` | `#3f434c` | Charcoal tabletop with fine grain (observed figs 4.21, 6.8) |
| `--srf-stage-sdk` | `#767c82` | Neutral grey stage of the control-state tables (observed pp. 154–185) |
| `--srf-launcher-plum` → `--srf-launcher-magenta` | `#1c0227` → `#a7014b` | Launcher ribbon (observed fig 8.20) |
| `--srf-btn-top` / `--srf-btn-bottom` / `--srf-btn-rim` | `#b9bdc1` / `#6d7479` / `#474d51` | SurfaceButton face and 2px rim (observed p. 155) |
| `--srf-glow` | `#ffffff` + white halo | Pressed/captured state of all controls |
| `--srf-field-top` / `--srf-field-bottom` | `#94a0a8` / `#d6d7d9` | SurfaceTextBox, dark top edge `#3e4144` |
| `--srf-list-top` / `--srf-list-bottom` | `#e0eaec` / `#a7b8c2` | SurfaceListBox |
| `--srf-card-body` | `#dfe4e7` | Concierge card body (observed fig 4.21) |
| `--srf-font` | Segoe UI → Open Sans | Sans only; px sizes, never below 12px |
| `--srf-radius-btn` | `9px` | Rounded, organic forms (p. 87) |
| `--srf-line` | `2px` | Minimum linework so rotation doesn't stair-step (p. 88) |
| `--srf-hit-min` / `--srf-hit` | `38px` / `44px` | Thumbs and targets never under 38px when pressed (p. 175) |
| `--srf-beat` / `--srf-settle-delay` | `150ms` / `400ms` | Motion rhythm (p. 97); drop back to the stage (p. 141) |

## Typography

- **Original:** Segoe (the guide also names Arial, Franklin Gothic, Frutiger, Helvetica and Univers as rendering well). Bold, plain sans serif; serifs only above 20px.
- **Web substitute:** `"Segoe UI"` where installed, then **Open Sans** (Google Fonts, OFL). Never embed Segoe files.
- **Roles:** hero `<h1>` on a card header `clamp(30px, 4.4vw, 44px)` 600; card titles 19px 600 white on the colour band; Launcher app names 17px (22px for the centred app); SurfaceButton labels 17px regular; body 15px; small print 13px. Nothing below 12px.
- **No all caps, no small caps.** Title Case only for titles of content (card titles, Launcher names); everything else sentence case.
- Text on the dark stage gets a 1px dark offset copy (`--srf-text-lift`) and never pure white; keep text inside a shape rather than floating.

## Colour

| Role | Token | Value |
|---|---|---|
| Stage / background | `--srf-stage` | `#3f434c` + grain; flat and evenly lit, no vignette |
| Control face | `--srf-btn-top`→`--srf-btn-bottom` | Cool grey vertical gradient, dark 2px rim, white top inner line, lighter lip at the base |
| Pressed / captured | `--srf-glow` | Solid white face, white outer glow |
| Disabled | `--srf-btn-face-disabled` | Flat `#7c8288`, text `#9aa0a5`, no gradient |
| Card bands | `--srf-cat-*` | Teal `#23a08e`, green, blue `#3f8dba`, orange `#bc681f`, gold, wine; lightened at the top |
| Card body | `--srf-card-body` | `#dfe4e7` with dark ink `#1d2226` |
| Accent | `--srf-accent` | Magenta `#c0168a`: Stack view-changer glyph, focus halo, Launcher |
| Error | `--srf-error-on-light` | `#9b0f45` on light cards, with a tinted strip and "!" disc |

**Depth:** no bevels. Depth is **2.5D**: drop shadows, a slight scale and transparency. The lighting model is a **ring light around the table**: shadows fall **toward the centre** of the screen and grow toward the edges. The example computes each item's shadow offset from its position (`--srf-sx`, `--srf-sy`). Keep depth shallow; never darken the edges.

## Layout & spacing

- **Gridless by default:** items sit on a loose 12-column grid only to get a sensible starting position, then rotate (`--srf-angle`, ±1–5° for text cards; photos can face any side, even upside down) and overlap a little. Text-heavy cards stay close to upright.
- **Every side gets something:** at least one photo faces the "far" edge (rotated ~170°).
- **Local grid inside each object:** 16px card padding, 12px between controls, 18px (`--srf-gap-group`) after an option group, buttons 12px apart and right-aligned by default (`.srf-btns--start` for left).
- **Access points:** 64px quarter-discs in all four corners (48px on phones), `position: fixed`, always above content and never hidden by anything except the Launcher's own chrome.
- **Heading rule (unambiguous):** the page's single `<h1>` is the **title on the hero card's colour band** (`.srf-card__head > h1.srf-hero__title`). Other card titles are `<h2 class="srf-card__title">`. The Launcher's app names and the stage label are not headings.
- **Phones (≤700px):** items stack in one column at full width, rotation drops to `--srf-angle-m` (0–1°), dragging and the rotate grips are off, order is hero (with hours) → photo → prices → stack → catalogue → form → address.

## Components

| Component | Look | States | Class |
|---|---|---|---|
| Tabletop | Charcoal grain, evenly lit | — | `.srf`, `.srf-table` |
| Access point | Glossy quarter-disc with thin highlight ring, small globe glyph | hover brighten, active flare | `.srf-access--tl/--tr/--bl/--br` |
| ScatterViewItem | Any content, rotated | active: scale 1.045, larger shadow, shimmer; settles 0.4s after release; disabled darker | `.srf-item`, `.is-active`, `.srf-item__rotate` |
| Card (Concierge) | Colour band with swoosh, white title + icon, light body, colour footer | close × glows white on press | `.srf-card`, `--teal/--green/--blue/--orange/--gold/--wine`, `__head`, `__icon`, `__title`, `__close`, `__body`, `__foot`, `__foot-link`, `__muted` |
| Card flip | Back side with more detail | `.is-flipped` | `.srf-flip`, `__inner`, `__front`, `__back` |
| Photo | Straight edges, white border | — | `.srf-photo` |
| SurfaceButton | Rounded grey gradient, 2px dark rim | hover brighten (web), pressed white + glow, disabled flat | `.srf-btn`, `--primary` (lit from within), `--round`, `.srf-btns` |
| SurfaceTextBox | Blue-grey gradient, dark top edge, inset | focus: white + glow; invalid: red rim | `.srf-field` (text, email, textarea, `date`, `time`, `datetime-local`) |
| Select | Same well as the text box with a chevron | focus white | `.srf-select` |
| SurfaceCheckBox | 30px rounded square, grey face, dark heavy tick | pressed white glow, disabled 45% | `.srf-check` |
| SurfaceRadioButton | 30px circle, black dot | same as check box | `.srf-radio` |
| SurfaceSlider | Thin dark track, small grey thumb | thumb grows ×1.6 and turns white while pressed | `.srf-slider`, `.srf-slider-row` |
| SurfaceScrollBar | 2px track, 7px white thumb | thumb glows on press | `.srf-scroll` |
| SurfaceListBox | Light blue-grey gradient, hairline rules | pressed paler, selected white | `.srf-list`, `__item`, `__meta` |
| Data table | Local grid on a card | — | `.srf-datatable`, `.is-num` |
| Stack / Scroller | Glass pod with label and magenta 2×2 view-changer; stretches into a stadium-shaped row | `.is-scroller` | `.srf-stack`, `__label`, `__pile`, `__changer` |
| Element menu | Round grey handle opening a column of pill items | handle lit while open | `.srf-menu`, `__handle`, `__items`, `__item` |
| Tabs | Segmented SurfaceButtons in one rim | selected = white with a colour underline | `.srf-tabs`, `.srf-tab`, `.srf-tabpanel` |
| Launcher (menu bar replacement and mobile nav) | Full-screen black/magenta ribbon, app icons in a row, centre app turns into a framed preview pane with description, half-disc "I'm done" at the bottom | arrows move, Enter opens, Esc closes | `.srf-launcher`, `__ribbon`, `__app`, `.is-center`, `__name`, `__icon`, `__preview`, `__desc`, `__end` |
| Notification | Dark band sliding in along one edge, pink half-disc dismiss tab, preview + title + body | `.is-open` | `.srf-notify`, `__dismiss`, `__inner`, `__preview`, `__title`, `__body` |
| Dialog | Session-timeout pattern: two large picture choices | pressed white | `.srf-dialog`, `__title`, `__msg`, `__choices`, `__choice`, `__thumb` |
| Contact halo | Glowing ring at every pointer-down | fades in 520ms | `.srf-halo` |
| Icons | Bold 2px line glyphs, 15–43px, inside the content they act on | — | `.srf-card__icon` |

### Markup cheatsheet

Unprefixed classes in `example.html` are page layout only.

| Class | Minimal markup |
|---|---|
| `.srf`, `.srf-table` | `<body class="srf"><div class="srf-table"><main>…</main></div></body>` |
| `.srf-access` | `<button class="srf-access srf-access--tl" aria-label="Open the launcher"><svg>…</svg></button>` (one per corner) |
| `.srf-item` | `<article class="srf-item" style="--srf-angle:-2deg; --srf-angle-m:0deg">…<button class="srf-item__rotate" aria-label="Turn this card"></button></article>` |
| `.srf-card` | `<div class="srf-card srf-card--teal"><header class="srf-card__head"><svg class="srf-card__icon">…</svg><h2 class="srf-card__title">Title</h2><button class="srf-card__close" aria-label="Put this card back">×</button></header><div class="srf-card__body">…</div><footer class="srf-card__foot"><a class="srf-card__foot-link" href="#">Map</a></footer></div>` |
| `.srf-flip` | `<div class="srf-flip"><div class="srf-flip__inner"><div class="srf-card srf-flip__front">…</div><div class="srf-card srf-flip__back" aria-hidden="true">…</div></div></div>` |
| `.srf-photo` | `<figure class="srf-item srf-photo" style="--srf-angle:171deg"><img alt="…"><figcaption>…</figcaption></figure>` |
| `.srf-btn`, `.srf-btns` | `<div class="srf-btns"><button class="srf-btn">Clear my answers</button><button class="srf-btn srf-btn--primary">Send my request</button></div>` (right-aligned; `--start` for left) |
| `.srf-field-row`, `.srf-label`, `.srf-field` | `<div class="srf-field-row"><label class="srf-label" for="n">Your name<span class="srf-req" aria-hidden="true">*</span></label><input class="srf-field" id="n" required></div>` |
| `.srf-select` | `<select class="srf-select"><option>Lisbon</option></select>` |
| `.srf-options`, `.srf-option`, `.srf-check`, `.srf-radio` | `<fieldset class="srf-options srf-options--inline"><legend>Century</legend><label class="srf-option"><input class="srf-radio" type="radio" name="c"> 1700s</label></fieldset>` |
| `.srf-slider` | `<div class="srf-slider-row"><input class="srf-slider" type="range"><output>70 cm</output></div>` |
| `.srf-list`, `.srf-scroll` | `<ul class="srf-list srf-scroll" role="listbox"><li class="srf-list__item" role="option" aria-selected="true" tabindex="0">Item <span class="srf-list__meta">34</span></li></ul>` |
| `.srf-datatable` | `<table class="srf-datatable"><tr><th>From</th><th class="is-num">Min</th></tr>…</table>` |
| `.srf-tabs` | `<div class="srf-tabs" role="tablist"><button class="srf-tab" role="tab" aria-selected="true" aria-controls="p1">By region</button></div><div class="srf-tabpanel" id="p1" role="tabpanel">…</div>` |
| `.srf-stack` | `<div class="srf-stack"><h2 class="srf-stack__label">Charts</h2><div class="srf-stack__pile srf-scroll"><figure class="srf-photo" style="--r:-6deg">…</figure></div><button class="srf-stack__changer" aria-pressed="false" aria-label="Spread the stack into a row"><svg>…</svg></button></div>` |
| `.srf-menu` | `<div class="srf-menu"><ul class="srf-menu__items" id="m" hidden><li><button class="srf-menu__item">Ask about framing</button></li></ul><button class="srf-menu__handle" aria-expanded="false" aria-controls="m"><span></span></button></div>` |
| `.srf-launcher` | `<div class="srf-launcher srf" role="dialog" aria-modal="true" hidden><div class="srf-launcher__ribbon"><button class="srf-launcher__app is-center"><span class="srf-launcher__name">Prints</span><span class="srf-launcher__icon">…</span><span class="srf-launcher__preview">…</span><span class="srf-launcher__desc">…</span></button></div><button class="srf-launcher__end">I'm done</button></div>` |
| `.srf-access--local` | `<div style="position:relative">…<button class="srf-access srf-access--local srf-access--tl" aria-label="Open the launcher"><svg>…</svg></button></div>` (access point pinned to the corners of a positioned container, for a tabletop embedded in a page) |
| `.srf-launcher--inline` | `<div class="srf-launcher srf-launcher--inline" role="dialog" aria-label="Launcher"><div class="srf-launcher__ribbon">…</div><button class="srf-launcher__end">I'm done</button></div>` (Launcher drawn inside its container, no zoom-in) |
| `.srf-menu--static`, `.srf-menu__item:disabled` | `<div class="srf-menu srf-menu--static"><ul class="srf-menu__items" id="m"><li><button class="srf-menu__item" disabled>Reserve (sold)</button></li></ul><button class="srf-menu__handle" aria-expanded="true" aria-controls="m"><span></span></button></div>` (open menu without the petal animation; disabled pills fade to 50%) |
| `.srf-notify` | `<div class="srf-notify is-open" role="status"><button class="srf-notify__dismiss" aria-label="Dismiss this message">×</button><div class="srf-notify__inner"><div class="srf-notify__preview">…</div><div><p class="srf-notify__title">Your prints are ready</p><p class="srf-notify__body">…</p></div></div></div>` |
| `.srf-dialog` | `<dialog class="srf-dialog"><h2 class="srf-dialog__title">Done for now</h2><p class="srf-dialog__msg">…</p><form method="dialog" class="srf-dialog__choices"><button class="srf-dialog__choice" value="continue"><span class="srf-dialog__thumb">…</span>Continue my activity</button>…</form></dialog>` |
| `.srf-hero__*`, `.srf-kv` | `<header class="srf-card__head"><h1 class="srf-hero__title">Shop</h1></header><div class="srf-card__body"><div class="srf-hero__grid"><div><p class="srf-hero__lead">…</p></div><aside class="srf-hero__facts"><h2>Opening Hours</h2><dl class="srf-kv"><div><dt>Saturday</dt><dd>10:00–18:00</dd></div></dl></aside></div></div>` |
| `.srf-pricelist` | `<ul class="srf-pricelist"><li class="srf-pricelist__row"><h3 class="srf-pricelist__name">Sea chart</h3><span class="srf-pricelist__price">€1,450</span><p class="srf-pricelist__desc">c. 1760</p></li></ul>` |
| `.srf-address` | `<address class="srf-address"><span>Rua da Rosa 112</span><a class="srf-address__link" href="tel:+351213555014">+351 213 555 014</a></address>` |
| `.srf-legend`, `.srf-req`, `.srf-error` | `<p class="srf-legend">Fields with <span class="srf-req">*</span> need an answer</p>` · `<p class="srf-error" id="e-err">This email address looks incomplete</p>` |
| `.srf-footer`, `.srf-stage-label`, `.srf-skip`, `.srf-halo` | `<footer class="srf-footer"><p>…</p></footer>` · `<p class="srf-stage-label">Spread them out</p>` · `<a class="srf-skip" href="#main">Skip</a>` · halo spans are created by script |

### Content patterns

- **(a) Key–value rows (`.srf-kv`):** bold term left, tabular value right, separated by a white hairline over a faint dark one (an etched rule, not a border).
- **(b) Price list (`.srf-pricelist`):** name 15px 600 left, price at the **same 15px** right, description in muted 14px under both. Never shrink the price.
- **(c) Hero (`.srf-hero__*`):** the hero is a wide card whose colour band carries the `<h1>`. Body is a two-column local grid: intro + buttons left, an inset `.srf-hero__facts` panel with opening hours right. On phones the facts follow the intro inside the same card, so they come before every other section.
- **(d) Address (`.srf-address`):** its own gold card ("Visit…"), semantic `<address>`, full phone and email as visible `tel:`/`mailto:` link text. Directions go on the card's back (flip).
- **(e) Required & errors:** a magenta `*` after the label (`aria-hidden`), native `required`, a legend line at the top of the form; on error the field gets `aria-invalid="true"`, a red rim and `aria-describedby` pointing to an `.srf-error` strip with a round "!" disc right under it.
- **(f) Option groups:** `.srf-options` always ends with an 18px gap (`--srf-gap-group`) before the next field; inline groups wrap.
- **Footer:** no bar. A quiet two-line caption lying on the stage between the bottom access points.

## Voice & copy

The guide's language principles: *casual and comfortable, clear and concise, direct and personal, not computer-based*.

- **Capitalisation scope:** Title Case only for **titles of content** (card titles, Launcher app names, the hero `<h1>`, inset panel headings such as "Opening Hours"). **Buttons, labels, list items, messages, descriptions and links use sentence case.** Never all caps.
- **Buttons say what the visitor would say:** "I'm done", "Continue my activity", "Send my request", "Show me the prints". Avoid single-word commands ("Reset", "Submit", "Clear") except where space forces it (tab labels like "By region" are fine).
- **No end punctuation** on buttons, labels, notifications or one-sentence messages. Use full stops only when a description has several sentences. Contractions are welcome; em dashes for emphasis.
- **Never apologise.** Say "Unfortunately, we can't open the catalogue", not "Sorry…". Name the thing ("We had to close Photos"), never "the application" or "files".
- **Ellipsis rule:** the guide uses none. Don't add "…" to commands, whether they open a dialog or link in-page.
- **Reading time:** keep transient text up at least one second per five words, plus a second or two to notice it.

## Interaction principles

- **Every touch gets a response:** a halo where the finger lands, a lift on the object, a glow on the control. The background answers touches too, quietly.
- **Act on release, inside the control:** a SurfaceButton runs its action when the last contact lifts while still over it; sliding off cancels.
- **Content is the interface:** touch the thing itself (a print, a map card) rather than a separate "View" button; icons hint, they don't replace content.
- **No fixed up:** objects can be turned to face anyone; plan default orientations so every side has something readable, and offer a way to reset the layout.
- **Shallow, ring-lit depth:** the object under a finger is always the topmost layer, grows ~4–5% and casts a larger shadow toward the centre; it drops back 0.4s after release.
- **Motion has a beat:** transitions in 150ms multiples, slow out; content slides in to show it scrolls; zoom transitions keep you oriented between the table and the Launcher.
- **Seamless navigation:** Access Points take you to the Launcher from anywhere, ending a session takes two steps ("I'm done", then a choice).
- **Grow upon touch:** small resting thumbs (7px scroll thumb) become ≥38px targets with a white aura while pressed.

## Adapting to a modern website

- **Hover (web addition):** buttons brighten 6% and rotate grips appear on hover. Touch screens have no hover, so neither may carry meaning.
- **Focus (web addition):** a 3px white outline with a magenta halo; the Launcher puts the ring on the centre preview. All widgets are real buttons, inputs, `<dialog>`, `role="tablist"`/`listbox` with arrow keys.
- **Rotation is optional for usability:** text cards stay within ±5° on desktop and 0–1° on phones; dragging is desktop-only; the rotate grip is a button that also takes Left/Right arrows (Shift = 15°). Keep the Launcher upright on the web (the table version turned it toward the corner you touched).
- **Contrast:** dark ink on `#dfe4e7` cards ≈14:1; stage text `#f1f2f3` on `#3f434c` ≈9:1; button ink on the grey gradient ≥6:1. Prompt text is darker than the original grey for legibility.
- **Reduced motion:** `prefers-reduced-motion` cuts transitions and halos to nothing.
- **Never** use `vh` on the page wrappers; the stage grows with its content.
- **How much to apply:** works as the whole site for showrooms, galleries, menus and kiosks. For an accent, a single dark "table" section with a few rotated cards and the glowing buttons is enough.

## Common mistakes

| Mistake | Fix |
|---|---|
| A tidy grid of upright cards on a dark page | Rotate items, let them overlap a little, face at least one photo toward the far edge, and make them draggable |
| Glossy Aqua/Vista buttons with specular highlights | SurfaceButtons are matte grey gradients with a 2px dark rim; the only "shine" is the **white glow when pressed** |
| Dark/inverted pressed state | Pressed is **solid white with a white halo**, for buttons, boxes, radios, text boxes and list rows |
| Shadows all falling down-right | Shadows fall toward the screen centre (ring light) and stay soft and shallow |
| Vignette or spotlight on the background | The table is evenly lit, edge to edge |
| A top menu bar or hamburger | Navigation lives in the corner Access Points and the magenta Launcher |
| ALL CAPS labels, "Submit", "Error!" | Sentence case, conversational verbs, no exclamation marks, no apologies |
| Hairline 1px icons and rules | 2px minimum linework, bold simple glyphs 15–43px |
| Serif body text | Plain sans; serifs only above 20px |
| Copying the Surface logo into the access points | Use your own simple glyph |

## Legal

Guidance here is paraphrased from the guide in original words; don't copy its text. Don't reuse the Microsoft or Surface logos, the Surface access-point mark, product names in a way that implies endorsement, or the Segoe font files; Open Sans is OFL-licensed. Present work as "inspired by the 2008 Surface tabletop", never as an official Microsoft product or partner. Example businesses, addresses and numbers are fictional.
